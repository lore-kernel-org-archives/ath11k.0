Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AE1606A321
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 18:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kR7pYtAg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AporGF6w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=; b=kR7pYtAgrWi1q1
	YLBHc+2dEUEBqikUqTNSl5ANavtlz+M9AzuAUMEGZwFBT5qVSor0B7RSoA4OPjSGpwmOIv7mwpOBi
	GDaCaCFv/ww79HEUYzIy3+uypvbpXhtpv/BT0sF/aNTy4gTG1JMks+gYfreCC8a3ONoj6K9hLmLjt
	x+ixTiO7sOMovZRokiAaB0ZjIwPTjVohNJWAEwJC91CUU5A3qgT1UKnhH1NQVAO3/D47sK5i3gs2K
	ij6LTFuNbxXlijzeBXo3kyKOi8HYUw/Nc/VDQ9oprjFeWYUIYWN81BK2G4DcCAakysVRhresvtGtF
	ZSypT6Iob17ddFjJXfwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtOJ-00000001Dvd-2M2t;
	Sun, 27 Dec 2026 18:54:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtOB-00000001Dpr-3yLM
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 18:54:46 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBm1ek694201
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=; b=PVg2tx3G9a9h7zGA
	wMcDbYEWFTzWfUf/6SfiVYu8vbeSs58MU15GrPbD/XX/c6+N514RSxJrYXYrNNZF
	FsTlJ9NsZAfCJcg9vm4v815bNxPTYdwQTO0aRZXgBIQqYmAWqCfxd1ZODTEjpvF+
	nxZzgCC27B0CJvzTWNxj2RiEYiLA4WHW1RT2vb7mMnPPpCIfU7/yDU2hh6vBorTB
	t26ZhK6E6SBOJtvcfWKNzCSccspRy97S19VW8jqQaYjDWYlwkir+gouzbKZRwHUk
	DtQEuAJw933CUfgTNhnPo/wPSkggrEaQCQf3aacwzXVVGOKUHFwGYEc/bnN6CMA/
	uif2bg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrk3qs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9545d18b186so321509085a.2
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 10:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397678; x=1799002478; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=AporGF6wK5E3js3GO1Yi7zvD8UV9giqSQRFEuNGUfopJEWq5mazyi5qrhBjjI+mzhL
         BjXIa6RJ4t5pWVj5lKlbIOXFc5jEQnOikGcfUmQxMFlJPc94XQWVlFsYR9saL5VCgMtG
         +83hB9GheKrDaUNa/B83P/nYIoPHnE6P7tRnpaLSwyc05iPxnAnbJGc7gOfM/ILgtfOs
         Ck2tDmjuUoL+tH1J2cmOGGfF/FX9fx9Nr9nkz0fR8wjv+M40DOFJv19WELYii+yg5jxs
         y+/hiVLz0aR5sg8r3T14JT13Pf5fRQVCOHBOa3Vdedf13AH7D9fPDrPOsZIABKNJ4q4e
         Ivpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397678; x=1799002478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=j6SGyw00zwSMSNi0KGqsItF2DBdCpKgIi5bnlM/8FybNGd5BPQ8VPsiYG7SNUZmWjI
         SPPJ4ScLaL0jefcW5tsVE4X83Jugagkgd2/Azubw3JkwWr1wBH8M1mv55CU6yyc2Q9Jz
         Veks/eckH/umWWPwUu7OiF4XGncWiiFqI7jqI3t6ssjEXS18Gg5K8VXpjE7i/m0YXrVp
         a07ErviJjKb+AtI7jp0sOeZWZtqgrOx7AtZcL81XeYrgCWMIVgh8fjSt2ooXKWSUHxAV
         UXYuvg31kYqDCjTzElTQkTcmxJhXM+p5SGbltBYjOVQ/yYpcnBX5Bro7HFdI8Zp0SHPr
         a3xQ==
X-Forwarded-Encrypted: i=1; AL+hErG661B5ZnBqc+Pd5jsdSFTwQt5OuteLqAjyxh25QhqbGXJNyzOh0CSoXOZc73kjSfn5r/vgBUk=@lists.infradead.org
X-Gm-Message-State: AB4q+uFgRN97l1OPwGTaDnOf0EKfT4qHS6IESBJjRgkWPEpliArka3Qb
	LHF7veu1YW3uHC7w+euFim1JyMx58DQ9IvBLgZ+0VthU7ljJZIknsmkzpm3ec/2Cs5gSI457WiT
	R3PzTp0OLE8kegywHGeRNxpI1OCavj1jnuP2I1fNt0g+VLQb0aDL9/sAchChtLG6c
X-Gm-Gg: AZFdTZccQVwU99s1dFBezFgCpWKWsWD/HZPNkqD0pH0qJyH6eWHxdWDq7SEnS4Wglf5
	DS8m+Q+HjFcMAmv3OKVEG1C9TjSMNvzOJaZTXMBEpvjyCIEpJy9xxyIZRHabMx2iBj6WYNFm1UV
	IioSv6qI3KQqsc8ikgLYEjW2k8fDyjnP8lBUCxXUKHRfMIGyUblmBYQCgcLhZPAclQqO7DaIkd2
	rT6Ta8thtCCnrOCcYLiQmUDiMGNfuLqBxuuxlo4NFONld6Oi0ydvCmG0NsZHhi+DMOt8RMHxmAT
	99Eiz2rWOnyY9E4TndCMtTGOiYreph94y7ue/K9nv8m/N7dEG1+77gTDaO2K1gjaemFAyMBKAES
	eOA4ep8PZGtULgaiwAfeb+LLpkIS7urLYBuGGxT7vmFYAt7Tt45E69FXz28Mt8Sh0pE3f98pXOk
	v15xvWg2/puML4WFFx3bu5IMuAo7n5G0k6epGUwYJnpRj8Ymt5TURVQU4y2RHuuTasDfAwgIKN
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175992785a.45.1798397678618;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175990585a.45.1798397678208;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:05 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sm8350: expand UART18 to 4 pins
 config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8350-wifi-v3-4-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dGZBJUJr67bWyB9wjmk36uPSsJMgKsH1VQ1XbwwsbSE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Wsq4MLXZUUUl9n/W8K/etxmeeD8hnvpOdK
 0U4BkDEI32JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1gAKCRCLPIo+Aiko
 1Ug5B/4tCFZPN/+2iamCqx0wup9jmmVQVgMxubdnKEDDkpSjMdkaesUmUhKX7pP0c6y8r0zFxV1
 r+NaF4x/GoUExXpQTT3OLdRHUohoHoW6Y1CyI3QhleQjvOyhCrdkJHWfgJXT2meAbiJozgM8+Ho
 eKBtyn6zuYWZMsU6dyCMhaSyQPB7ZeIRkQI3JtxEfi6pIrbI8+p4XcTkIpA7qxHKgT4dimsihI1
 pThwjTMJSRcrSnpwS8N1+fL4SogSqPphFJSGQg57UmjeF8beO/T+tRiWMeM44dRyqqtkegKRBtl
 cFa389a+PDsosjCxG62EOmGPuW+4FbYuWhov56uqPBlKirBC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b315eef cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=GNmHCbt0ONPBLg8daWUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: CaYKXv8qQvJ825WNUpndxyNvfsDB5A_1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX+bRZsboCISfD
 Lbiy7sOHAQ6MzqZojTcsMiGwrUztd11fAWkeESK5J2rO7T+cUwCq6MXIpmfybFDtPIlhaIo1DYL
 dx6jWhaxmPqf3BKQHzVzwokCXRqMZCM=
X-Proofpoint-ORIG-GUID: CaYKXv8qQvJ825WNUpndxyNvfsDB5A_1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXxTiGfw3wtE08
 BVo1pM/fNE/Pecn3ElBSh240rA7mOvnan8hk+2S/Y/AcJyvMS/AaVfAAFbkhFEM+F614IRtypJN
 87CL2u44e/cccGsq8kE2hlXFNKnmflHMWDM5wyuRhjjzYLI+cFKsbFmPLSV47hq672kgA4SvWaj
 RA5tNNUTJ/5IJw0cPEdobvz++c6j7vS2GSyxrQ5yHf/i5UnbwgVSjgZJTqWzsQmAg6H7ldBUEaU
 F7PUzUF7uPMPxzDioAPHw6aZHiJELaAbjMnBkDybrTXzf98OlWA1CeUMl1iWX0l7d0IXEb0xqNX
 NOW7c06Sbexj7nAkzg4mEToXPB5DIzzjob1ZeumMyNsWYnS7AcnwMDOF2MwPjmFfVXiFXcPPhlo
 l37oqCjagUKlk+K2gMj8xDgA2w1od+NPBanrmHHm668mgkWeG8cotXGNvA94ZMHNxfNt8u8EqkE
 c8UhK+P2a1FvrviOJpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1011 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_105440_004510_DBCE2BE2 
X-CRM114-Status: GOOD (  13.26  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SM8350 platforms the primary use of UART18 is a 4-pin UART (targeting
Bluetooth or other similar applications). Add all 4 pins to the default
pinctrl entry for the UART.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index a4ef0cd7f664..f1cd8f4aedca 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -3862,7 +3862,7 @@ qup_uart6_default: qup-uart6-default-state {
 			};
 
 			qup_uart18_default: qup-uart18-default-state {
-				pins = "gpio68", "gpio69";
+				pins = "gpio68", "gpio69", "gpio70", "gpio71";
 				function = "qup18";
 				drive-strength = <2>;
 				bias-disable;

-- 
2.47.3


