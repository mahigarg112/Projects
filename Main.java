package com.babylearn;

import com.babylearn.ui.AdminFrame;
import com.babylearn.ui.LoginFrame;
import com.babylearn.util.DatabaseUtil;

import javax.swing.*;

public class Main {
    public static void main(String[] args) {

        // Set system look and feel
        try { UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName()); }
        catch (Exception ignored) {}

        SwingUtilities.invokeLater(() -> {
            try {
                // Step 1: Connect to DB
                DatabaseUtil.getConnection();

                // Step 2: Auto-migrate — adds any missing tables/columns.
                // Safe to run every time. Never drops data.
                DatabaseUtil.migrateDatabase();

                // Step 3: Check if launched with --admin flag
                boolean adminMode = args.length > 0 && "--admin".equals(args[0]);
                if (adminMode) {
                    new AdminFrame().setVisible(true);
                } else {
                    new LoginFrame().setVisible(true);
                }

            } catch (Exception e) {
                JOptionPane.showMessageDialog(null,
                    "Database connection failed!\n\n" +
                    "Steps to fix:\n" +
                    "  1. Make sure MySQL is running\n" +
                    "  2. Open util/DatabaseUtil.java\n" +
                    "  3. Change PASS to your MySQL root password\n" +
                    "  4. Run database/schema_swing.sql in MySQL Workbench\n\n" +
                    "Error: " + e.getMessage(),
                    "Database Error", JOptionPane.ERROR_MESSAGE);
            }
        });
    }
}