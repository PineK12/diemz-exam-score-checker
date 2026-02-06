package com.DiemZ.dao;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import com.DiemZ.entity.Truong;

@Repository
public class TruongDAO {
	@Autowired
	private HibernateTemplate hibernate;

	// Lay Truong theo maTruong
	public Truong getTruong_Ma(String maTruong) {
		Truong trg = hibernate.get(Truong.class, maTruong);
		return trg;
	}

	// Lay ds tat ca Truong hoac ds Truong theo tenTruong da search
	public List<Truong> getTruongsPaging(String keyword, int page, int pageSize) {
		return hibernate.execute(session -> {
			String sql = "SELECT * FROM Truong";
			if (keyword != null && !keyword.trim().isEmpty()) {
				sql += " WHERE tenTruong COLLATE utf8mb4_unicode_ci LIKE :tenTruong";
			}

			Query<Truong> query = session.createNativeQuery(sql, Truong.class);

			if (keyword != null && !keyword.trim().isEmpty()) {
				query.setParameter("tenTruong", "%" + keyword.trim().toLowerCase() + "%");
			}

			query.setFirstResult(page * pageSize);
			query.setMaxResults(pageSize);
			return query.getResultList();
		});
	}

	// Dem tat ca Truong hoac Truong da search theo tenTruong
	public long countTruongs(String keyword) {
		return hibernate.execute(session -> {
			String sql = "SELECT COUNT(*) FROM Truong";
			if (keyword != null && !keyword.trim().isEmpty()) {
				sql += " WHERE tenTruong COLLATE utf8mb4_unicode_ci LIKE :tenTruong";
			}

			Query<?> query = session.createNativeQuery(sql);
			if (keyword != null && !keyword.trim().isEmpty()) {
				query.setParameter("tenTruong", "%" + keyword.trim().toLowerCase() + "%");
			}

			Object result = query.getSingleResult();
			return ((Number) result).longValue();
		});
	}

	// Khi chon Quan1 co the lay ca Q10, 11, 12 nen can phan biet bang dau phay dung
	// sau Quan1
	// Va ThuDuc la truong hop dac biet (dung cuoi cung)
	private String phanBietQuan1(String location) {
		if (location.equals("Thành phố Thủ Đức")) {
			return "%" + location + "%";
		}
		if (!location.endsWith(",")) {
			location += ",";
		}

		return "%" + location + "%";
	}

	// Lay Truong theo Filter
	public List<Truong> getTruongsFilter(String location, String own, String type, int page, int pageSize) {
		return hibernate.execute(session -> {
			String hql = "FROM Truong t WHERE 1=1";

			if (location != null && !location.isEmpty()) {
				hql += " AND t.diaChi LIKE :location";
			}
			if (type != null && !type.isEmpty()) {
				hql += " AND t.LTruong.tenLoai = :type";
			}
			if (own != null && !own.isEmpty()) {
				hql += " AND t.LSoHuu.tenSoHuu = :own";
			}

			Query<Truong> query = session.createQuery(hql, Truong.class);

			if (location != null && !location.isEmpty()) {
				query.setParameter("location", phanBietQuan1(location));
			}
			if (type != null && !type.isEmpty()) {
				query.setParameter("type", type);
			}
			if (own != null && !own.isEmpty()) {
				query.setParameter("own", own);
			}

			query.setFirstResult(page * pageSize);
			query.setMaxResults(pageSize);

			return query.getResultList();
		});
	}

	// Dem tat ca Truong da Filter
	public long countTruongsFilter(String location, String own, String type) {
		return hibernate.execute(session -> {
			String sql = "SELECT COUNT(*) FROM Truong " + "JOIN LoaiTruong ON Truong.maLoai = LoaiTruong.maLoai "
					+ "JOIN LoaiSoHuu ON Truong.maSoHuu = LoaiSoHuu.maSoHuu ";

			List<String> conditions = new ArrayList<>();

			if (location != null && !location.isEmpty()) {
				conditions.add("Truong.diaChi LIKE :location");
			}
			if (type != null && !type.isEmpty()) {
				conditions.add("LoaiTruong.tenLoai = :type");
			}
			if (own != null && !own.isEmpty()) {
				conditions.add("LoaiSoHuu.tenSoHuu = :own");
			}

			if (!conditions.isEmpty()) {
				sql += " WHERE " + String.join(" AND ", conditions);
			}

			Query<?> query = session.createNativeQuery(sql);

			if (location != null && !location.isEmpty()) {
				query.setParameter("location", phanBietQuan1(location));
			}
			if (type != null && !type.isEmpty()) {
				query.setParameter("type", type);
			}
			if (own != null && !own.isEmpty()) {
				query.setParameter("own", own);
			}

			Object result = query.getSingleResult();
			return ((Number) result).longValue();
		});
	}
}