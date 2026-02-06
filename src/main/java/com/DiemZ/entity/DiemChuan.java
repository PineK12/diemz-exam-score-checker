package com.DiemZ.entity;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

@Entity
@Table(name = "diemchuan")
public class DiemChuan {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int maDiem;
	private String namHoc;
	private Float NV1;
	private Float NV2;
	private Float NV3;

	@ManyToOne
	@JoinColumn(name = "maTruong")
	private Truong truong;

	public int getMaDiem() {
		return maDiem;
	}

	public void setMaDiem(int maDiem) {
		this.maDiem = maDiem;
	}

	public String getNamHoc() {
		return namHoc;
	}

	public void setNamHoc(String namHoc) {
		this.namHoc = namHoc;
	}

	public Float getNV1() {
		return NV1;
	}

	public void setNV1(Float nV1) {
		NV1 = nV1;
	}

	public Float getNV2() {
		return NV2;
	}

	public void setNV2(Float nV2) {
		NV2 = nV2;
	}

	public Float getNV3() {
		return NV3;
	}

	public void setNV3(Float nV3) {
		NV3 = nV3;
	}

	public Truong getTruong() {
		return truong;
	}

	public void setTruong(Truong truong) {
		this.truong = truong;
	}
}
