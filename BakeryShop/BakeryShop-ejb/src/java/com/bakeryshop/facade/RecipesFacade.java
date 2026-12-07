/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.bakeryshop.facade;

import com.bakeryshop.entity.Recipes;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;

/**
 *
 * @author ACER
 */
@Stateless
public class RecipesFacade extends AbstractFacade<Recipes> {

    @PersistenceContext(unitName = "BakeryShop-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public RecipesFacade() {
        super(Recipes.class);
    }
    
}
