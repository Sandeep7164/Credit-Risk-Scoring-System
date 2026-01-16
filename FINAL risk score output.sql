
DROP PROCEDURE score_credit_risk;
USE xyz;

DELIMITER $$

CREATE PROCEDURE score_credit_risk (
    IN age FLOAT,
    IN income FLOAT,
    IN loan_amount FLOAT,
    IN credit_score FLOAT,
    OUT risk_score FLOAT
)
BEGIN
    DECLARE z FLOAT;

    SET z =
        -0.7892944719941991
        + (-0.24101754117016833 * age)
        + (-0.4122144447373582 * income)
        + (-0.36268268880246063 * loan_amount)
        + (-0.42780093201531316 * credit_score);

    SET risk_score = 1 / (1 + EXP(-LEAST(GREATEST(z, -20), 20)));
END$$

DELIMITER ;


CALL score_credit_risk(
    35,
    50000,
    150000,
    680,
    @risk
);

SELECT @risk AS credit_risk_probability;
