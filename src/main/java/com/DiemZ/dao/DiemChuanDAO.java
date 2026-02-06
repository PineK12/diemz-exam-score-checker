package com.DiemZ.dao;

import java.util.List;

import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import com.DiemZ.entity.DiemChuan;

@Repository
public class DiemChuanDAO {
	@Autowired
	private HibernateTemplate hibernate;

	// lay ds Diem Chuan cua 1 truong
	public List<DiemChuan> getDiem(String maTruong) {
		return hibernate.execute(session -> {
			String hql = "SELECT * FROM DiemChuan WHERE maTruong = :maTruong";

			Query<DiemChuan> query = session.createNativeQuery(hql, DiemChuan.class);
			query.setParameter("maTruong", maTruong);

			List<DiemChuan> list = query.getResultList();
			return list.isEmpty() ? null : list;
		});
	}
}