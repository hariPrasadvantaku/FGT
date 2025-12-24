package com.dao;

import java.util.List;

import com.pojo.Goal;

public interface GoalDAO {

    void addGoal(Goal goal);

    Goal getLatestGoalByUserId(int userId);

    double getLatestSavingGoalByUserId(int userId);

    boolean deleteGoal(int goalId);

    boolean updateGoal(Goal goal);

    int getGoalIdByUserId(int userId);

    void autoCreateNextGoalIfExpired(int userId);
    
    List<Goal> getAllGoalsByUserId(int userId);
}
