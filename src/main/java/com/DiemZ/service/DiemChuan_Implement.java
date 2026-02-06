package com.DiemZ.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.DiemZ.dao.DiemChuanDAO;
import com.DiemZ.entity.DiemChuan;

@Service
public class DiemChuan_Implement implements DiemChuanSERVICE {
	@Autowired
	private DiemChuanDAO diemChuanDAO;

	@Override
	@Transactional
	public List<DiemChuan> getDiem(String maTruong) {
		return diemChuanDAO.getDiem(maTruong);
	}
}
