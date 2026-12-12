package jp.ac.hal.model;

public class HealthCheckLogic {
    public void execute(Health health) {
        double height = health.getHeight();
        double weight = health.getWeight();

        if (height <= 0 || weight <= 0) {
            health.setBmi(0.0);
            health.setBodyType("判定不可");
            return;
        }

        double heightM = height / 100.0;
        double bmi = weight / (heightM * heightM);
        health.setBmi(bmi);

        if (bmi < 18.5) {
            health.setBodyType("痩せ型");
        } else if (bmi < 25.0) {
            health.setBodyType("普通");
        } else {
            health.setBodyType("肥満");
        }
    }
}
