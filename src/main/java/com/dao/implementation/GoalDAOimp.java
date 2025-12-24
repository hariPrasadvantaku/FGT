package com.dao.implementation;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.dao.GoalDAO;
import com.db.DBConnection;
import com.pojo.Goal;

public class GoalDAOimp implements GoalDAO {

    private Connection conn;

    public GoalDAOimp() {
        conn = DBConnection.getConnection();
    }

    @Override
    public void addGoal(Goal goal) {
        String sql = "INSERT INTO goals(user_id, goal_date, monthly_income, saving_goal) VALUES (?,?,?,?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, goal.getUserId());
            ps.setDate(2, goal.getGoalDate());
            ps.setDouble(3, goal.getMonthlyIncome());
            ps.setDouble(4, goal.getSavingGoal());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Goal getLatestGoalByUserId(int userId) {

        String sql = "SELECT * FROM goals WHERE user_id=? ORDER BY goal_date DESC LIMIT 1";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Goal g = new Goal();
                g.setGoalId(rs.getInt("goal_id"));
                g.setUserId(rs.getInt("user_id"));
                g.setGoalDate(rs.getDate("goal_date"));
                g.setMonthlyIncome(rs.getDouble("monthly_income"));
                g.setSavingGoal(rs.getDouble("saving_goal"));
                return g;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public double getLatestSavingGoalByUserId(int userId) {
        String sql = "SELECT saving_goal FROM goals WHERE user_id=? ORDER BY goal_date DESC LIMIT 1";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getDouble(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int getGoalIdByUserId(int userId) {
        String sql = "SELECT goal_id FROM goals WHERE user_id=? ORDER BY goal_date DESC LIMIT 1";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }

    @Override
    public boolean deleteGoal(int goalId) {
        String sql = "DELETE FROM goals WHERE goal_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, goalId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean updateGoal(Goal goal) {
        String sql = "UPDATE goals SET goal_date=?, monthly_income=?, saving_goal=? WHERE goal_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate(1, goal.getGoalDate());
            ps.setDouble(2, goal.getMonthlyIncome());
            ps.setDouble(3, goal.getSavingGoal());
            ps.setInt(4, goal.getGoalId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // 🔥 AUTO CREATE NEXT MONTH GOAL
    @Override
    public void autoCreateNextGoalIfExpired(int userId) {

        Goal lastGoal = getLatestGoalByUserId(userId);
        if (lastGoal == null) return;

        LocalDate goalMonth = lastGoal.getGoalDate().toLocalDate();
        LocalDate endOfMonth = goalMonth.withDayOfMonth(goalMonth.lengthOfMonth());

        if (LocalDate.now().isAfter(endOfMonth)) {

            LocalDate nextMonth = goalMonth.plusMonths(1);

            Goal newGoal = new Goal();
            newGoal.setUserId(userId);
            newGoal.setGoalDate(Date.valueOf(nextMonth));
            newGoal.setMonthlyIncome(lastGoal.getMonthlyIncome());
            newGoal.setSavingGoal(lastGoal.getSavingGoal());

            addGoal(newGoal);
        }
    }
    
    @Override
    public List<Goal> getAllGoalsByUserId(int userId) {
        List<Goal> list = new ArrayList<>();

        String sql = "SELECT * FROM goals WHERE user_id=? ORDER BY goal_date DESC";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Goal g = new Goal();
                g.setGoalId(rs.getInt("goal_id"));
                g.setUserId(rs.getInt("user_id"));
                g.setGoalDate(rs.getDate("goal_date"));
                g.setMonthlyIncome(rs.getDouble("monthly_income"));
                g.setSavingGoal(rs.getDouble("saving_goal"));
                list.add(g);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

}
