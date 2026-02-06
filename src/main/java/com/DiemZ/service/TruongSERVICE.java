package com.DiemZ.service;

import java.util.List;

import com.DiemZ.entity.Truong;

public interface TruongSERVICE {
	public Truong getTruong_Ma(String maTruong);

	public List<Truong> getTruongsPaging(String keyword, int page, int pageSize);

	public long countTruongs(String keyword);

	public List<Truong> getTruongsFilter(String location, String own, String type, int page, int pageSize);

	public long countTruongsFilter(String location, String own, String type);
}
