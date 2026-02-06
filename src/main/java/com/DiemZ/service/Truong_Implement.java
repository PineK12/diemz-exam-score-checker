package com.DiemZ.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.DiemZ.dao.TruongDAO;
import com.DiemZ.entity.Truong;

@Service
public class Truong_Implement implements TruongSERVICE {
	@Autowired
	private TruongDAO truongDAO;

	@Override
	@Transactional
	public Truong getTruong_Ma(String maTruong) {
		return truongDAO.getTruong_Ma(maTruong);
	}

	@Override
	@Transactional
	public List<Truong> getTruongsPaging(String keyword, int page, int pageSize) {
		return truongDAO.getTruongsPaging(keyword, page, pageSize);
	}

	@Override
	@Transactional
	public long countTruongs(String keyword) {
		return truongDAO.countTruongs(keyword);
	}

	@Override
	@Transactional
	public List<Truong> getTruongsFilter(String location, String own, String type, int page, int pageSize) {
		return truongDAO.getTruongsFilter(location, own, type, page, pageSize);
	}

	@Override
	@Transactional
	public long countTruongsFilter(String location, String own, String type) {
		return truongDAO.countTruongsFilter(location, own, type);
	}
}
