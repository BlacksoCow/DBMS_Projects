#ifndef __DATABASE_H_
#define __DATABASE_H_

#include <windows.h>
#include <sql.h>
#include <sqlext.h>
#include <string>

bool isValidDate(const std::string& dateStr);
void executeSalesTrendsQuery(SQLHSTMT stmt);
void executeDefectivePartTrackingQuery(SQLHSTMT stmt);
void executeTopBrandsByRevenueQuery(SQLHSTMT stmt);
void executeTopBrandsByUnitSalesQuery(SQLHSTMT stmt);
void executeSeasonalSalesPatternsQuery(SQLHSTMT stmt);
void executeDealerInventoryEfficiencyQuery(SQLHSTMT stmt);
void executeSupplierCoverageQuery(SQLHSTMT stmt);

#endif