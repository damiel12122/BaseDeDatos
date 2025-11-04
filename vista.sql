--VISTA

CREATE OR REPLACE FORCE EDITIONABLE VIEW PJ.VW_DATOS_DIMENSIONES_VENTAS AS
SELECT
    -- Keys de Dimensiones
    c.CUSTOMER_KEY,
    l.LOCATION_KEY,
    d.DATE_KEY,
    t.TIME_KEY,
    p.PRODUCT_KEY,
    s.SHIPPING_KEY,
    pay.PAYMENT_KEY,
    st.STATUS_KEY,

    -- Metricas (Hechos)
    src.TRANSACTION_ID,
    src.CUSTOMER_ID,
    src.TOTAL_PURCHASES,
    src.AMOUNT,
    src.TOTAL_AMOUNT,
    src.FEEDBACK       AS FEEDBACK_DESC,
    src.RATINGS        AS RATING_DESC,
    src.PRODUCTS,

    -- Atributos fuente (para trazabilidad y auditoría)
    src.NAME,
    src.EMAIL,
    src.PHONE,
    src.ADDRESS,
    src.CITY,
    src.STATE,
    src.ZIPCODE,
    src.COUNTRY,
    src.AGE,
    src.GENDER,
    src.INCOME,
    src.CUSTOMER_SEGMENT,
    src.PRODUCT_CATEGORY,
    src.PRODUCT_BRAND,
    src.PRODUCT_TYPE,
    src.SHIPPING_METHOD,
    src.PAYMENT_METHOD,
    src.ORDER_STATUS,
    src.DATE_          AS DATE_DESC,
    src.YEAR           AS YEAR_DESC,
    src.MONTH          AS MONTH_DESC,
    src.TIME           AS TIME_DESC

FROM PJ.DATOS src

    -- Dimension Cliente
    LEFT JOIN PJ.DIM_CUSTOMER c
        ON c.CUSTOMER_ID_NAT = src.CUSTOMER_ID

    -- Dimension Ubicacion
    LEFT JOIN PJ.DIM_LOCATION l
        ON TRIM(l.ADDRESS_DESC) = TRIM(NVL(src.ADDRESS, '~~'))
       AND TRIM(l.CITY_DESC) = TRIM(NVL(src.CITY, '~~'))
       AND TRIM(l.STATE_DESC) = TRIM(NVL(src.STATE, '~~'))
       AND TRIM(l.ZIPCODE_DESC) = TRIM(NVL(src.ZIPCODE, '~~'))
       AND TRIM(l.COUNTRY_DESC) = TRIM(NVL(src.COUNTRY, '~~'))

    -- Dimension Producto
    LEFT JOIN PJ.DIM_PRODUCT p
        ON TRIM(p.PRODUCT_CATEGORY) = TRIM(NVL(src.PRODUCT_CATEGORY, '~~'))
       AND TRIM(p.PRODUCT_BRAND) = TRIM(NVL(src.PRODUCT_BRAND, '~~'))
       AND TRIM(p.PRODUCT_TYPE) = TRIM(NVL(src.PRODUCT_TYPE, '~~'))
       AND TRIM(p.PRODUCTS_DESC) = TRIM(NVL(src.PRODUCTS, '~~'))

    -- Dimensión Fecha
    LEFT JOIN PJ.DIM_DATE d
        ON TRIM(d.DATE_DESC) = TRIM(NVL(src.DATE_, '~~'))
       AND NVL(d.YEAR_DESC, 0) = NVL(src.YEAR, 0)
       AND TRIM(d.MONTH_DESC) = TRIM(NVL(src.MONTH, '~~'))

    -- Dimension Tiempo
    LEFT JOIN PJ.DIM_TIME t
        ON TRIM(t.TIME_DESC) = TRIM(NVL(src.TIME, '~~'))

    -- Dimension Envio
    LEFT JOIN PJ.DIM_SHIPPING s
        ON TRIM(s.SHIPPING_DESC) = TRIM(NVL(src.SHIPPING_METHOD, '~~'))

    -- Dimension Pago
    LEFT JOIN PJ.DIM_PAYMENT pay
        ON TRIM(pay.PAYMENT_DESC) = TRIM(NVL(src.PAYMENT_METHOD, '~~'))

    -- Dimension Estado del pedido
    LEFT JOIN PJ.DIM_STATUS st
        ON TRIM(st.STATUS_DESC) = TRIM(NVL(src.ORDER_STATUS, '~~'));
