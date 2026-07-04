#include <iostream>
#include <windows.h>
#include <sql.h>
#include <sqlext.h>
#include <string>
#include "database.h"
using namespace std;

/* Date validation */
bool isValidDate(const string& dateStr) {
    if (dateStr.length() != 10) return false;
    if (dateStr[4] != '-' || dateStr[7] != '-') return false;

    for (int i = 0; i < 10; i++) {
        if (i == 4 || i == 7) continue;
        if (!isdigit(dateStr[i])) return false;
    }
    int year = stoi(dateStr.substr(0, 4));
    int month = stoi(dateStr.substr(5, 2));
    int day = stoi(dateStr.substr(8, 2));
    int daysInMonth[13] = { 0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
    if ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) daysInMonth[2] = 29;

    return (1 <= month && month <= 12 && 1 <= day && day <= daysInMonth[month]);
}

/* Display user interface for queries */
void displayMenu() {
    cout << "=============================================" << endl;
    cout << "      AUTOMOBILE COMPANY SYSTEM (ODBC)" << endl;
    cout << "=============================================" << endl;
    cout << "1. Sales Trends" << endl;
    cout << "2. Defective Part Tracking" << endl;
    cout << "3. Top 2 Brands by Revenue Past Year" << endl;
    cout << "4. Top 2 Brands by Unit Sales Past Year" << endl;
    cout << "5. Seasonal Sales Patterns" << endl;
    cout << "6. Dealer Inventory Efficiency" << endl;
    cout << "7. Supplier Coverage" << endl;
    cout << "0. Exit Program" << endl;
    cout << "=============================================" << endl;
    cout << "Choose an option: ";
}

/* Sales Trends: Show sales trends for various brands over the past 3 years, broken down by year, month, and week
   and further by buyer gender and income range */
void executeSalesTrendsQuery(SQLHSTMT stmt) {
    cout << "\n[Query 1] Execute Sales Trends" << endl;
    SQLCloseCursor(stmt);
    SQLWCHAR query[] = L"SELECT B.Name, T.Year, T.Month, T.Week, C.Gender, "
                       L"CASE WHEN C.Anuual_Income >= 100000 THEN 'High' "
                       L"     WHEN C.Anuual_Income >= 50000 THEN 'Medium' "
                       L"     ELSE 'Low' END AS Income_Range, COUNT(*) AS Units_Sold, SUM(P.Sale_Price) AS Total_Revenue "
                       L"FROM Sale_Transactions T "
                       L"JOIN Sale_Price P ON T.Dealer_ID = P.Dealer_ID AND T.VIN = P.VIN "
                       L"JOIN Vehicle V ON T.VIN = V.VIN "
                       L"JOIN Model M ON V.Model_ID = M.ID "
                       L"JOIN Brands B ON M.Brand_ID = B.ID "
                       L"JOIN Customers C ON T.Customer_ID = C.Customer_ID "
                       L"WHERE T.Year >= 2023 "
                       L"GROUP BY B.Name, T.Year, T.Month, T.Week, C.Gender, Income_Range "
                       L"ORDER BY B.Name, T.Year, T.Month, T.Week;";

    if (SQL_SUCCEEDED(SQLExecDirectW(stmt, query, SQL_NTS))) {
        char brand[50], gender[20], income[20];
        int yr, mo, wk, units;
        double rev;
        SQLLEN lB, lY, lM, lW, lG, lI, lU, lR;
        cout << "\nBrand | Year | Month | Week | Gender | Income | Units | Revenue" << endl;
        cout << "===============================================================" << endl;
        while (SQLFetch(stmt) == SQL_SUCCESS) {
            SQLGetData(stmt, 1, SQL_C_CHAR, brand, sizeof(brand), &lB);
            SQLGetData(stmt, 2, SQL_C_LONG, &yr, 0, &lY);
            SQLGetData(stmt, 3, SQL_C_LONG, &mo, 0, &lM);
            SQLGetData(stmt, 4, SQL_C_LONG, &wk, 0, &lW);
            SQLGetData(stmt, 5, SQL_C_CHAR, gender, sizeof(gender), &lG);
            SQLGetData(stmt, 6, SQL_C_CHAR, income, sizeof(income), &lI);
            SQLGetData(stmt, 7, SQL_C_LONG, &units, 0, &lU);
            SQLGetData(stmt, 8, SQL_C_DOUBLE, &rev, 0, &lR);
            cout << brand << " | " << yr << " | " << mo << " | " << wk << " | " << gender << " | " << income << " | " << units << " | $" << rev << endl;
        }
    }
    else
        cout << "[Error] Query execution failed." << endl;
}

/* Defective Part Tracking: Given a defective part (e.g., transmissions supplied by a specific supplier between two dates),
   find the VIN of each affected vehicle and the customer to whom it was sold */
void executeDefectivePartTrackingQuery(SQLHSTMT stmt) {
    string supplierName, startDate, endDate;
    cout << "\nEnter Supplier Name (e.g, Bosch Global Parts): ";
    cin.ignore();
    getline(cin, supplierName);
    if (supplierName.empty()) {
        cout << "[Error] Supplier name cannot be empty." << endl;
        return;
    }
    cout << "Enter Start Date (YYYY-MM-DD): ";
    cin >> startDate;
    if (!isValidDate(startDate)) {
        cout << "[Error] Invalid date format. Please use YYYY-MM-DD." << endl;
        return;
    }
    cout << "Enter End Date (YYYY-MM-DD): ";
    cin >> endDate;
    if (!isValidDate(endDate)) {
        cout << "[Error] Invalid date format. Please use YYYY-MM-DD." << endl;
        return;
    }

    cout << "\n[Query 2] Track Defective Parts" << endl;
    SQLCloseCursor(stmt);
    SQLWCHAR query[] = L"SELECT P.VIN, C.Name, C.Phone_Number "
                       L"FROM Physical_Parts P "
                       L"JOIN Supplier_made SM ON P.Serial_Number = SM.Serial_Number "
                       L"JOIN Suppliers S ON SM.ID = S.ID "
                       L"JOIN Sale_Transactions T ON P.VIN = T.VIN "
                       L"JOIN Customers C ON T.Customer_ID = C.Customer_ID "
                       L"WHERE S.Name = ? AND P.Manufacturing_Date BETWEEN ? AND ?;";

    if (!SQL_SUCCEEDED(SQLPrepareW(stmt, query, SQL_NTS))) {
        cout << "[Error] Failed to prepare statement." << endl;
        return;
    }

    SQLBindParameter(stmt, 1, SQL_PARAM_INPUT, SQL_C_CHAR, SQL_VARCHAR, supplierName.length(), 0, (SQLPOINTER)supplierName.c_str(), 0, NULL);
    SQLBindParameter(stmt, 2, SQL_PARAM_INPUT, SQL_C_CHAR, SQL_VARCHAR, startDate.length(), 0, (SQLPOINTER)startDate.c_str(), 0, NULL);
    SQLBindParameter(stmt, 3, SQL_PARAM_INPUT, SQL_C_CHAR, SQL_VARCHAR, endDate.length(), 0, (SQLPOINTER)endDate.c_str(), 0, NULL);

    if (SQL_SUCCEEDED(SQLExecute(stmt))) {
        char vin[18], custName[50], phone[25];
        SQLLEN lV, lN, lP;
        bool hasData = false;
        cout << "\nAffected VIN | Customer Name | Phone Number" << endl;
        cout << "===========================================" << endl;
        while (SQLFetch(stmt) == SQL_SUCCESS) {
            hasData = true;
            SQLGetData(stmt, 1, SQL_C_CHAR, vin, sizeof(vin), &lV);
            SQLGetData(stmt, 2, SQL_C_CHAR, custName, sizeof(custName), &lN);
            SQLGetData(stmt, 3, SQL_C_CHAR, phone, sizeof(phone), &lP);
            cout << vin << " | " << custName << " | " << phone << endl;
        }
        if (!hasData)
            cout << "No data." << endl;
    }
    else
        cout << "[Error] Query execution failed." << endl;
}

/* Top Brands by Revenue: Find the top 2 brands by dollar-amount sold in the past year */
void executeTopBrandsByRevenueQuery(SQLHSTMT stmt) {
    cout << "\n[Query 3] Find Top 2 Brands by Revenue Past Year" << endl;
    SQLCloseCursor(stmt);
    SQLWCHAR query[] = L"SELECT B.Name, SUM(P.Sale_Price) AS Total_Sales "
                       L"FROM Sale_Transactions T "
                       L"JOIN Sale_Price P ON T.Dealer_ID = P.Dealer_ID AND T.VIN = P.VIN "
                       L"JOIN Vehicle V ON T.VIN = V.VIN "
                       L"JOIN Model M ON V.Model_ID = M.ID "
                       L"JOIN Brands B ON M.Brand_ID = B.ID "
                       L"WHERE T.Year = 2025 " 
                       L"GROUP BY B.Name "
                       L"ORDER BY Total_Sales DESC "
                       L"LIMIT 2;";

    if (SQL_SUCCEEDED(SQLExecDirectW(stmt, query, SQL_NTS))) {
        char brand[50];
        double totalSales;
        SQLLEN lB, lS;
        cout << "\nBrand Name | Total Revenue" << endl;
        cout << "==========================" << endl;
        while (SQLFetch(stmt) == SQL_SUCCESS) {
            SQLGetData(stmt, 1, SQL_C_CHAR, brand, sizeof(brand), &lB);
            SQLGetData(stmt, 2, SQL_C_DOUBLE, &totalSales, 0, &lS);
            cout << brand << " | $" << totalSales << endl;
        }
    }
    else
        cout << "[Error] Query execution failed." << endl;
}

/* Top Brands by Unit Sales: Find the top 2 brands by unit sales in the past year */
void executeTopBrandsByUnitSalesQuery(SQLHSTMT stmt) {
    cout << "\n[Query 4] Find Top 2 Brands by Unit Sales Past Year" << endl;
    SQLCloseCursor(stmt);
    SQLWCHAR query[] = L"SELECT B.Name, COUNT(*) AS Units_Sold "
                       L"FROM Sale_Transactions T "
                       L"JOIN Vehicle V ON T.VIN = V.VIN "
                       L"JOIN Model M ON V.Model_ID = M.ID "
                       L"JOIN Brands B ON M.Brand_ID = B.ID "
                       L"WHERE T.Year = 2025 "
                       L"GROUP BY B.Name "
                       L"ORDER BY Units_Sold DESC "
                       L"LIMIT 2;";

    if (SQL_SUCCEEDED(SQLExecDirectW(stmt, query, SQL_NTS))) {
        char brand[50];
        int units;
        SQLLEN lB, lU;
        cout << "\nBrand Name | Units Sold" << endl;
        cout << "=======================" << endl;
        while (SQLFetch(stmt) == SQL_SUCCESS) {
            SQLGetData(stmt, 1, SQL_C_CHAR, brand, sizeof(brand), &lB);
            SQLGetData(stmt, 2, SQL_C_LONG, &units, 0, &lU);
            cout << brand << " | " << units << " units" << endl;
        }
    }
    else
        cout << "[Error] Query execution failed." << endl;
}

/* Seasonal Sales Patterns: Identify the month(s) in which a particular body style (e.g., convertibles) sells best */
void executeSeasonalSalesPatternsQuery(SQLHSTMT stmt) {
    string bodyStyle;
    cout << "\nEnter Body Style (e.g., Sedan, SUV, Convertible): ";
    cin >> bodyStyle;
    if (bodyStyle.empty()) {
        cout << "[Error] Body style input cannot be empty." << endl;
        return;
    }

    cout << "\n[Query 5] Analyze Seasonal Sales Patterns" << endl;
    SQLCloseCursor(stmt);
    SQLWCHAR query[] = L"SELECT T.Month, COUNT(*) AS Style_Units_Sold "
                       L"FROM Sale_Transactions T "
                       L"JOIN Vehicle V ON T.VIN = V.VIN "
                       L"JOIN Model M ON V.Model_ID = M.ID "
                       L"WHERE M.Body_Style = ? "
                       L"GROUP BY T.Month "
                       L"ORDER BY Style_Units_Sold DESC;";

    if (!SQL_SUCCEEDED(SQLPrepareW(stmt, query, SQL_NTS))) return;
    SQLBindParameter(stmt, 1, SQL_PARAM_INPUT, SQL_C_CHAR, SQL_VARCHAR, bodyStyle.length(), 0, (SQLPOINTER)bodyStyle.c_str(), 0, NULL);

    if (SQL_SUCCEEDED(SQLExecute(stmt))) {
        int month, units;
        SQLLEN lM, lU;
        bool hasData = false;
        cout << "\nMonth | Units Sold (" << bodyStyle << ")" << endl;
        cout << "==========================================" << endl;
        while (SQLFetch(stmt) == SQL_SUCCESS) {
            hasData = true;
            SQLGetData(stmt, 1, SQL_C_LONG, &month, 0, &lM);
            SQLGetData(stmt, 2, SQL_C_LONG, &units, 0, &lU);
            cout << month << " | " << units << " units" << endl;
        }
        if (!hasData)
            cout << "No data for body style: " << bodyStyle << endl;
    }
    else
        cout << "[Error] Query execution failed." << endl;
}

/* Dealer Inventory Efficiency: Find the dealers who keep a vehicle in inventory for the longest average time */
void executeDealerInventoryEfficiencyQuery(SQLHSTMT stmt) {
    cout << "\n[Query 6] Analyze Dealer Inventory Efficiency" << endl;
    SQLCloseCursor(stmt);
    SQLWCHAR query[] = L"SELECT D.Name, AVG(DATEDIFF(STR_TO_DATE(CONCAT(T.Year, '-', T.Month, '-01'), '%Y-%m-%d'), I.Added_Date)) AS Avg_Days "
                       L"FROM Inventory I "
                       L"JOIN Dealers D ON I.Dealer_ID = D.Dealer_ID "
                       L"JOIN Sale_Transactions T ON I.VIN = T.VIN "
                       L"GROUP BY D.Name "
                       L"ORDER BY Avg_Days DESC;";

    if (SQL_SUCCEEDED(SQLExecDirectW(stmt, query, SQL_NTS))) {
        char dealer[50];
        double avgDays;
        SQLLEN lD, lA;
        cout << "\nDealer Name | Avg Retention Days" << endl;
        cout << "================================" << endl;
        while (SQLFetch(stmt) == SQL_SUCCESS) {
            SQLGetData(stmt, 1, SQL_C_CHAR, dealer, sizeof(dealer), &lD);
            SQLGetData(stmt, 2, SQL_C_DOUBLE, &avgDays, 0, &lA);
            cout << dealer << " | " << avgDays << " days" << endl;
        }
    }
    else
        cout << "[Error] Query execution failed." << endl;
}

/* Supplier Coverage: Identify the supplier that provides parts for the largest number
   of distinct models across all brands */
void executeSupplierCoverageQuery(SQLHSTMT stmt) {
    cout << "\n[Query 7] Analyze Supplier Coverage" << endl;
    SQLCloseCursor(stmt);
    SQLWCHAR query[] = L"SELECT S.Name, COUNT(DISTINCT V.Model_ID) AS Models_Covered "
                       L"FROM Suppliers S "
                       L"JOIN Supplier_made SM ON S.ID = SM.ID "
                       L"JOIN Physical_Parts PP ON SM.Serial_Number = PP.Serial_Number "
                       L"JOIN Vehicle V ON PP.VIN = V.VIN "
                       L"GROUP BY S.Name "
                       L"ORDER BY Models_Covered DESC;";

    if (SQL_SUCCEEDED(SQLExecDirectW(stmt, query, SQL_NTS))) {
        char supplier[50];
        int modelsCount;
        SQLLEN lS, lM;
        cout << "\nSupplier Name | Distinct Models Covered" << endl;
        cout << "=======================================" << endl;
        while (SQLFetch(stmt) == SQL_SUCCESS) {
            SQLGetData(stmt, 1, SQL_C_CHAR, supplier, sizeof(supplier), &lS);
            SQLGetData(stmt, 2, SQL_C_LONG, &modelsCount, 0, &lM);
            cout << supplier << " | " << modelsCount << " models" << endl;
        }
    }
    else
        cout << "[Error] Query execution failed." << endl;
}

/* Retrieve user option */
int getUserChoice() {
    int choice;
    cin >> choice;
    if (cin.fail()) {
        cin.clear();
        cin.ignore(1000, '\n');
        return -1;
    }
    return choice;
}

int main(int argc, char** argv) {
    SQLHENV env;
    SQLHDBC dbc;
    SQLHSTMT stmt;
    SQLAllocHandle(SQL_HANDLE_ENV, SQL_NULL_HANDLE, &env);
    SQLSetEnvAttr(env, SQL_ATTR_ODBC_VERSION, (void*)SQL_OV_ODBC3, 0);
    SQLAllocHandle(SQL_HANDLE_DBC, env, &dbc);

    /* Database Connection Settings */
    SQLWCHAR conn[] = L"DSN=project2_mysql; UID=root; PWD=kwanwoo2002; DATABASE=Automobile_Company;";

    cout << "Connecting to Database..." << endl;
    if (!SQL_SUCCEEDED(SQLDriverConnectW(dbc, NULL, conn, SQL_NTS, NULL, 0, NULL, SQL_DRIVER_COMPLETE))) {
        cout << "[Error] Connection failed." << endl;
        SQLFreeHandle(SQL_HANDLE_DBC, dbc); SQLFreeHandle(SQL_HANDLE_ENV, env);
        return 1;
    }
    cout << "Database Connected Successfully!\n" << endl;
    SQLAllocHandle(SQL_HANDLE_STMT, dbc, &stmt);

    /* Main loop */
    while (true) {
        displayMenu();
        int choice = getUserChoice();
        if (choice == 0) {
            cout << "\nExiting Program. Goodbye!" << endl;
            break;
        }
        else if (choice == -1) {
            cout << "\n[Error] Invalid input. Enter a number." << endl;
            continue;
        }

        switch (choice) {
            case 1: executeSalesTrendsQuery(stmt); break;
            case 2: executeDefectivePartTrackingQuery(stmt); break;
            case 3: executeTopBrandsByRevenueQuery(stmt); break;
            case 4: executeTopBrandsByUnitSalesQuery(stmt); break;
            case 5: executeSeasonalSalesPatternsQuery(stmt); break;
            case 6: executeDealerInventoryEfficiencyQuery(stmt); break;
            case 7: executeSupplierCoverageQuery(stmt); break;
            default: cout << "\n[Error] Invalid choice. Select between 0 and 7." << endl; break;
        }
    }

    /* Free Resources and Disconnect */
    SQLFreeHandle(SQL_HANDLE_STMT, stmt);
    SQLDisconnect(dbc);
    SQLFreeHandle(SQL_HANDLE_DBC, dbc);
    SQLFreeHandle(SQL_HANDLE_ENV, env);
    return 0;
}