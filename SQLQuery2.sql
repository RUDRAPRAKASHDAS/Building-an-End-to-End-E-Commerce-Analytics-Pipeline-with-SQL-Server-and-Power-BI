
/****** Object:  Database [ecommerce_dw]    Script Date: 08-12-2026 00:06:11 ******/
CREATE DATABASE [ecommerce_dw]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'ecommerce_dw', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\ecommerce_dw.mdf' , SIZE = 335872KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'ecommerce_dw_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\ecommerce_dw_log.ldf' , SIZE = 335872KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [ecommerce_dw] SET COMPATIBILITY_LEVEL = 170
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [ecommerce_dw].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [ecommerce_dw] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [ecommerce_dw] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [ecommerce_dw] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [ecommerce_dw] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [ecommerce_dw] SET ARITHABORT OFF 
GO
ALTER DATABASE [ecommerce_dw] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [ecommerce_dw] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [ecommerce_dw] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [ecommerce_dw] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [ecommerce_dw] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [ecommerce_dw] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [ecommerce_dw] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [ecommerce_dw] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [ecommerce_dw] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [ecommerce_dw] SET  ENABLE_BROKER 
GO
ALTER DATABASE [ecommerce_dw] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [ecommerce_dw] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [ecommerce_dw] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [ecommerce_dw] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [ecommerce_dw] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [ecommerce_dw] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [ecommerce_dw] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [ecommerce_dw] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [ecommerce_dw] SET  MULTI_USER 
GO
ALTER DATABASE [ecommerce_dw] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [ecommerce_dw] SET DB_CHAINING OFF 
GO
ALTER DATABASE [ecommerce_dw] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [ecommerce_dw] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [ecommerce_dw] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [ecommerce_dw] SET OPTIMIZED_LOCKING = OFF 
GO
ALTER DATABASE [ecommerce_dw] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [ecommerce_dw] SET QUERY_STORE = ON
GO
ALTER DATABASE [ecommerce_dw] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [ecommerce_dw]
GO
/****** Object:  Schema [bronze]    Script Date: 08-12-2026 00:06:12 ******/
CREATE SCHEMA [bronze]
GO
/****** Object:  Schema [gold]    Script Date: 08-12-2026 00:06:12 ******/
CREATE SCHEMA [gold]
GO
/****** Object:  Schema [silver]    Script Date: 08-12-2026 00:06:12 ******/
CREATE SCHEMA [silver]
GO
/****** Object:  Table [bronze].[Customers]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [bronze].[Customers](
	[customer_id] [nvarchar](50) NOT NULL,
	[customer_unique_id] [nvarchar](50) NULL,
	[customer_zip_code_prefix] [int] NULL,
	[customer_city] [nvarchar](50) NULL,
	[customer_state] [nvarchar](50) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [bronze].[order_items]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [bronze].[order_items](
	[order_id] [varchar](100) NULL,
	[order_item_id] [varchar](100) NULL,
	[product_id] [varchar](100) NULL,
	[seller_id] [varchar](100) NULL,
	[shipping_limit_date] [varchar](100) NULL,
	[price] [varchar](100) NULL,
	[freight_value] [varchar](100) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [bronze].[orders]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [bronze].[orders](
	[orders_id] [nvarchar](50) NOT NULL,
	[customer_id] [nvarchar](50) NOT NULL,
	[order_status] [nvarchar](50) NOT NULL,
	[order_purchase_timestamp] [datetime2](7) NOT NULL,
	[order_approved_at] [datetime2](7) NULL,
	[order_delivered_carrier_date] [datetime2](7) NULL,
	[order_delivered_customer_date] [datetime2](7) NULL,
	[order_estimated_delivery_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [bronze].[payments]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [bronze].[payments](
	[order_id] [nvarchar](50) NOT NULL,
	[payment_sequential] [tinyint] NOT NULL,
	[payment_type] [nvarchar](50) NOT NULL,
	[payment_installments] [tinyint] NOT NULL,
	[payment_value] [float] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [bronze].[Products]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [bronze].[Products](
	[product_id] [nvarchar](100) NOT NULL,
	[product_category_name] [nvarchar](100) NULL,
	[product_name_length] [nvarchar](50) NULL,
	[product_description_length] [nvarchar](50) NULL,
	[product_photos_qty] [nvarchar](50) NULL,
	[product_weight_g] [nvarchar](50) NULL,
	[product_length_cm] [nvarchar](100) NULL,
	[product_height_cm] [nvarchar](100) NULL,
	[product_width_cm] [nvarchar](100) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [bronze].[reviews]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [bronze].[reviews](
	[review_id] [nvarchar](50) NOT NULL,
	[order_id] [nvarchar](50) NOT NULL,
	[review_score] [tinyint] NOT NULL,
	[review_comment_title] [nvarchar](50) NULL,
	[review_comment_message] [nvarchar](250) NULL,
	[review_creation_date] [datetime2](7) NOT NULL,
	[review_answer_timestamp] [datetime2](7) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_category]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_category](
	[category_pt] [varchar](100) NOT NULL,
	[category_en] [varchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[category_pt] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_customer]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_customer](
	[customer_unique_id] [nvarchar](50) NULL,
	[city] [nvarchar](50) NULL,
	[state] [nvarchar](50) NULL,
	[segment] [varchar](30) NULL,
	[monetary] [decimal](12, 2) NULL,
	[frequency_flag] [varchar](10) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_customer_rfm]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_customer_rfm](
	[customer_unique_id] [nvarchar](50) NULL,
	[last_order] [date] NULL,
	[recency_days] [int] NULL,
	[orders] [int] NULL,
	[monetary] [decimal](38, 2) NULL,
	[r_score] [bigint] NULL,
	[m_score] [bigint] NULL,
	[frequency_flag] [varchar](8) NOT NULL,
	[segment] [varchar](20) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_date]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_date](
	[Date] [date] NULL,
	[Year] [int] NULL,
	[Month] [int] NULL,
	[MonthName] [nvarchar](30) NULL,
	[YearMonth] [nvarchar](4000) NULL,
	[WeekdayNo] [int] NULL,
	[WeekdayName] [nvarchar](30) NULL,
	[is_complete_month] [int] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_funnel]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_funnel](
	[step_no] [int] NULL,
	[step] [varchar](20) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_order_status]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_order_status](
	[order_status] [nvarchar](50) NOT NULL,
	[is_revenue_status] [int] NOT NULL,
	[status_group] [varchar](60) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_product]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_product](
	[product_id] [nvarchar](100) NOT NULL,
	[category_pt] [nvarchar](100) NULL,
	[photos_qty] [int] NULL,
	[weight_g] [int] NULL,
	[category_en] [varchar](100) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_stage]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_stage](
	[stage_no] [int] NULL,
	[stage] [varchar](30) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dim_time]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dim_time](
	[Hour] [bigint] NULL,
	[daypart] [varchar](9) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dq_issues]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dq_issues](
	[run_ts] [datetime2](7) NULL,
	[issue] [varchar](80) NULL,
	[source_file] [varchar](30) NULL,
	[row_count] [int] NULL,
	[treatment] [varchar](60) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dq_layer_counts]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dq_layer_counts](
	[run_ts] [datetime2](7) NULL,
	[table_name] [varchar](30) NULL,
	[bronze_rows] [int] NULL,
	[silver_rows] [int] NULL,
	[gold_rows] [int] NULL,
	[rejected_rows] [int] NULL,
	[status] [varchar](10) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[dq_pipeline_log]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[dq_pipeline_log](
	[table_name] [varchar](11) NOT NULL,
	[rows_loaded] [int] NULL,
	[run_end_ts] [datetime2](7) NOT NULL,
	[run_status] [varchar](7) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[fact_order_items]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[fact_order_items](
	[order_id] [varchar](100) NULL,
	[order_item_id] [int] NULL,
	[product_id] [varchar](100) NULL,
	[seller_id] [varchar](100) NULL,
	[shipping_limit_ts] [datetime2](7) NULL,
	[price] [decimal](10, 2) NULL,
	[freight_value] [decimal](10, 2) NULL,
	[review_score] [int] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[fact_orders]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[fact_orders](
	[order_id] [nvarchar](50) NOT NULL,
	[customer_unique_id] [nvarchar](50) NULL,
	[order_status] [nvarchar](50) NOT NULL,
	[purchase_ts] [datetime2](7) NOT NULL,
	[purchase_date] [date] NULL,
	[approved_ts] [datetime2](7) NULL,
	[carrier_ts] [datetime2](7) NULL,
	[delivered_ts] [datetime2](7) NULL,
	[estimated_ts] [datetime2](7) NULL,
	[delivery_days] [float] NULL,
	[is_late] [int] NOT NULL,
	[days_late] [int] NULL,
	[is_first_order] [int] NOT NULL,
	[purchase_hour] [int] NULL,
	[cohort_month] [varchar](7) NULL,
	[months_since_first] [int] NULL,
	[approval_days] [float] NULL,
	[carrier_days] [float] NULL,
	[last_mile_days] [float] NULL,
	[delivery_status] [varchar](20) NULL,
	[days_in_status] [int] NULL,
	[is_stuck] [int] NULL,
	[has_invalid_payment] [int] NULL,
	[is_low_review] [int] NULL,
	[review_score] [int] NULL,
	[main_payment_type] [varchar](20) NULL,
	[order_value] [decimal](12, 2) NULL,
	[issues] [varchar](80) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[fact_payments]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[fact_payments](
	[order_id] [nvarchar](50) NOT NULL,
	[payment_sequential] [tinyint] NOT NULL,
	[payment_type] [nvarchar](50) NOT NULL,
	[installments] [tinyint] NOT NULL,
	[payment_value] [decimal](10, 2) NULL,
	[is_valid_payment] [int] NOT NULL,
	[installment_group] [varchar](10) NULL,
	[installment_sort] [int] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [gold].[fact_reviews]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [gold].[fact_reviews](
	[review_id] [nvarchar](50) NOT NULL,
	[order_id] [nvarchar](50) NOT NULL,
	[review_score] [tinyint] NOT NULL,
	[creation_date] [datetime2](7) NOT NULL,
	[comment_flag] [int] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[customers]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [silver].[customers](
	[customer_id] [nvarchar](50) NOT NULL,
	[customer_unique_id] [nvarchar](50) NULL,
	[zip_code] [varchar](10) NULL,
	[customer_city] [nvarchar](50) NULL,
	[customer_state] [nvarchar](50) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[order_items]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [silver].[order_items](
	[order_id] [varchar](100) NULL,
	[order_item_id] [int] NULL,
	[product_id] [varchar](100) NULL,
	[seller_id] [varchar](100) NULL,
	[shipping_limit_ts] [datetime2](7) NULL,
	[price] [decimal](10, 2) NULL,
	[freight_value] [decimal](10, 2) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[orders]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [silver].[orders](
	[order_id] [nvarchar](50) NOT NULL,
	[customer_id] [nvarchar](50) NOT NULL,
	[order_status] [nvarchar](50) NOT NULL,
	[purchase_ts] [datetime2](7) NOT NULL,
	[approved_ts] [datetime2](7) NULL,
	[carrier_ts] [datetime2](7) NULL,
	[delivered_ts] [datetime2](7) NULL,
	[estimated_ts] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[payments]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [silver].[payments](
	[order_id] [nvarchar](50) NOT NULL,
	[payment_sequential] [tinyint] NOT NULL,
	[payment_type] [nvarchar](50) NOT NULL,
	[installments] [tinyint] NOT NULL,
	[payment_value] [decimal](10, 2) NULL,
	[is_valid_payment] [int] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[products]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [silver].[products](
	[product_id] [nvarchar](100) NOT NULL,
	[category_pt] [nvarchar](100) NULL,
	[photos_qty] [int] NULL,
	[weight_g] [int] NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[reviews]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [silver].[reviews](
	[review_id] [nvarchar](50) NOT NULL,
	[order_id] [nvarchar](50) NOT NULL,
	[review_score] [tinyint] NOT NULL,
	[creation_date] [datetime2](7) NOT NULL,
	[comment_flag] [int] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [silver].[Reviews_Backup]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [silver].[Reviews_Backup](
	[review_id] [nvarchar](50) NOT NULL,
	[order_id] [nvarchar](50) NOT NULL,
	[review_score] [tinyint] NOT NULL,
	[creation_date] [datetime2](7) NOT NULL,
	[comment_flag] [int] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  StoredProcedure [gold].[usp_refresh_dq]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [gold].[usp_refresh_dq]
AS
BEGIN
  DECLARE @t datetime2 = SYSDATETIME();

  INSERT INTO gold.dq_layer_counts (run_ts, table_name, bronze_rows, silver_rows, gold_rows, status)
  SELECT @t,'customers',   (SELECT COUNT(*) FROM bronze.Customers),   (SELECT COUNT(*) FROM silver.customers),   (SELECT COUNT(*) FROM gold.dim_customer),    'success' UNION ALL
  SELECT @t,'orders',      (SELECT COUNT(*) FROM bronze.orders),      (SELECT COUNT(*) FROM silver.orders),      (SELECT COUNT(*) FROM gold.fact_orders),      'success' UNION ALL
  SELECT @t,'order_items', (SELECT COUNT(*) FROM bronze.order_items), (SELECT COUNT(*) FROM silver.order_items), (SELECT COUNT(*) FROM gold.fact_order_items), 'success' UNION ALL
  SELECT @t,'payments',    (SELECT COUNT(*) FROM bronze.payments),    (SELECT COUNT(*) FROM silver.payments),    (SELECT COUNT(*) FROM gold.fact_payments),    'success' UNION ALL
  SELECT @t,'reviews',     (SELECT COUNT(*) FROM bronze.reviews),     (SELECT COUNT(*) FROM silver.reviews),     (SELECT COUNT(*) FROM gold.fact_reviews),     'success' UNION ALL
  SELECT @t,'products',    (SELECT COUNT(*) FROM bronze.Products),    (SELECT COUNT(*) FROM silver.products),    (SELECT COUNT(*) FROM gold.dim_product),      'success';

  UPDATE gold.dq_layer_counts SET rejected_rows = bronze_rows - silver_rows WHERE run_ts = @t;

  TRUNCATE TABLE gold.dq_issues;
  INSERT INTO gold.dq_issues (run_ts, issue, source_file, row_count, treatment)
  SELECT @t,'Blank row','Customers',(SELECT COUNT(*) FROM bronze.Customers WHERE NULLIF(LTRIM(RTRIM(customer_id)),'') IS NULL),'Rejected in Silver' UNION ALL
  SELECT @t,'customer_id with 2 unique ids','Customers',(SELECT COUNT(*) FROM (SELECT customer_id FROM bronze.Customers WHERE NULLIF(LTRIM(RTRIM(customer_id)),'') IS NOT NULL GROUP BY customer_id HAVING COUNT(DISTINCT customer_unique_id) > 1) x),'One id kept, flagged' UNION ALL
  SELECT @t,'Blank row','Order_items',(SELECT COUNT(*) FROM bronze.order_items WHERE NULLIF(LTRIM(RTRIM(order_id)),'') IS NULL),'Rejected in Silver' UNION ALL
  SELECT @t,'Orders without line items','Orders vs items',(SELECT COUNT(*) FROM gold.fact_orders o WHERE NOT EXISTS (SELECT 1 FROM gold.fact_order_items i WHERE i.order_id = o.order_id)),'Excluded from revenue' UNION ALL
  SELECT @t,'Delivered but no delivery date','Orders',(SELECT COUNT(*) FROM gold.fact_orders WHERE order_status = 'delivered' AND delivered_ts IS NULL),'Flagged' UNION ALL
  SELECT @t,'Not delivered but has delivery date','Orders',(SELECT COUNT(*) FROM gold.fact_orders WHERE order_status <> 'delivered' AND delivered_ts IS NOT NULL),'Flagged' UNION ALL
  SELECT @t,'Orders with more than one review','Reviews',(SELECT COUNT(*) FROM (SELECT order_id FROM bronze.reviews GROUP BY order_id HAVING COUNT(*) > 1) x),'Latest review kept' UNION ALL
  SELECT @t,'Zero-value payments','Payments',(SELECT COUNT(*) FROM gold.fact_payments WHERE payment_value = 0),'Flagged invalid' UNION ALL
  SELECT @t,'Payment type not_defined','Payments',(SELECT COUNT(*) FROM gold.fact_payments WHERE payment_type = 'not_defined'),'Flagged invalid' UNION ALL
  SELECT @t,'Zero installments','Payments',(SELECT COUNT(*) FROM gold.fact_payments WHERE installments = 0),'Flagged invalid' UNION ALL
  SELECT @t,'Orders without payment','Payments',(SELECT COUNT(*) FROM gold.fact_orders o WHERE NOT EXISTS (SELECT 1 FROM gold.fact_payments p WHERE p.order_id = o.order_id)),'Flagged invalid' UNION ALL
  SELECT @t,'Missing product category','Products',(SELECT COUNT(*) FROM gold.dim_product WHERE category_pt = 'unknown'),'Labelled Unknown' UNION ALL
  SELECT @t,'Items with zero freight','Order_items',(SELECT COUNT(*) FROM gold.fact_order_items WHERE freight_value = 0),'Review with business' UNION ALL
  SELECT @t,'Items priced below 1.00','Order_items',(SELECT COUNT(*) FROM gold.fact_order_items WHERE price < 1),'Review with business';
END;
GO
/****** Object:  StoredProcedure [gold].[usp_refresh_pipeline_log]    Script Date: 08-12-2026 00:06:12 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [gold].[usp_refresh_pipeline_log]
AS
BEGIN
    DECLARE @t datetime2 = SYSDATETIME();

    INSERT INTO gold.dq_pipeline_log (table_name, rows_loaded, run_end_ts, run_status)
    SELECT 'orders',      COUNT(*), @t, 'success' FROM gold.fact_orders      UNION ALL
    SELECT 'order_items', COUNT(*), @t, 'success' FROM gold.fact_order_items UNION ALL
    SELECT 'payments',    COUNT(*), @t, 'success' FROM gold.fact_payments    UNION ALL
    SELECT 'reviews',     COUNT(*), @t, 'success' FROM gold.fact_reviews;
END;
GO
USE [master]
GO
ALTER DATABASE [ecommerce_dw] SET  READ_WRITE 
GO
Thank YOU