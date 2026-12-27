Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063C2606A31A
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 20:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b5RK9dEz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOXbxEvZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VYqfzHcy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=; b=b5RK9dEzWmlsvFPgiA8McjRFOG
	AxuWNP9cj1muUOIr1XdH0nKtH3M6A6k/qGPzEdtB2zzhovtvrN7RznW0AisVyQ3L52TADfzfhQ/ib
	m9t0hPvJM43zjyxDTOOrId1ghyRskWlAJC1PP+YpqsZ/jk3U9s4jTnbMbMoLhEHSpXqbg3+1JiRt7
	kMJGSe78WNL5iAetk6Mnv+krSwjXC9pz7MerdHfL9zf7YoLqC3yUypKVTNvL8Isy1jcx1Kd36eB9M
	7RtHqZ0pgtOnGlPkpFaZuZ8xKNITeN++8gYQUaoTaVKlQ9I3uOVvm1B63JkqNpXsVb0Iqn4v+cyeY
	bMNAuQdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhufi-00000001GWV-2Frt;
	Sun, 27 Dec 2026 20:16:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhuff-00000001GW9-0WrW
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 20:16:48 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK0rGj1977295
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 20:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=99R8js0SKUybkhepSFQ2cr
	iN8SHQ4vMo+Gt5EP3JBXA=; b=VOXbxEvZPKya9ULWZeyK4zvk9A3nim2ruFBhhK
	8AIy7ey/r7wfofmMtcw+XqeyIRzy9Jwx24Cwd64RdsHCY3vL+GXbKqxdW0e34oLh
	1rf/DV7L3cYSgLWMHket4FA6mse8JL5fQLAbRFZXvNLudafsvFv5GNek8eSbCYub
	s7wgRkv3tKqDnbL8+y5Kg3HsNc21aCedLX84XrpB1KRUHkGF/boZzjvxGAhIQiK6
	XEa3XfwwGxgI1gao2lW83bFcXlMwL5Xo6PsNQ+1d7W8VLHrAjPG1i9wXX047QQsf
	WJSa93+6siZZ+1yfCiAbMjh8V7hnp99JvOu1xw4vUiryP2SQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fb72y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 20:16:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75f10so947748585a.3
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 12:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402605; x=1799007405; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=;
        b=VYqfzHcyvuC3YRohQ46mVshs2ilesOTWuJptsK/5kY772dQhzNCLTaYRBzaB1D7gFd
         DoPIhy/Su2ipv4H2FHvvFryO/9BjXBg8jcCNhd3YpMKKOzG2qR2V5onPOiESrR9NQHLr
         jQbse1soo3ciQ5vqj2aj7Bj5mbmRGdpA1P0d3o7YMXik1twrHyj7T1KrTnV1JZ8+ZrJb
         kTpnrjT5cs5RrMleN54XVRjhvElb6AkOWlGXxIi3fNN4xf1aEXUx0XBB8zZ51DkF5GOL
         TTfVRNgdtcBoIhL31p8G8mPGi1LzDYAVqj4CJiZCIAfoW2uLtd4bR5QqEkGNhDaqtDyz
         Ilcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402605; x=1799007405;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=99R8js0SKUybkhepSFQ2criN8SHQ4vMo+Gt5EP3JBXA=;
        b=HKPPncBMpoGCxsungBkTDzgRKujdvCulZfcXtNZU3xnht4eQKFPi0ZnmRQISL+p4lN
         WNoXZwr+MejsUJ5nPpJ/460DF3SIRodd3u8QrAY+hHxAUzHZy6JBaVtJjh6wlbkGdzLU
         Yf/rSY78V+WQ+wgMc26zEBWS21jN1ZFHgHM148JyETQ5qHI6DlGTRtZ3qdrZ/uHeiPiE
         kLJBu6w/N8VaKzzNPwAKFFsAMil38+k2epMgCUwqz+V//YtFobiNzptiLefBwVW/zUcL
         EXCi5R6yfGyZfApbxd7Fhj1fxzpfn+n6lQr3FTWAoiUaRekiiGgJeCVmYBvB+UFs8EOa
         Pv9w==
X-Forwarded-Encrypted: i=1; AL+hErHl+67+qfyZPuYhEn6e+AhgCIPLVqGm3Fytj7rgziW74fJAEmzBaDtMnO8E9sKy1ycUKpVSRRw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHXZ+1ycSJpspx2zovP7BbHAWde68F88TckJHwcOmOPtaNe48Ym
	vQohhc9b2D7PfBxbpHEgDgSqOEf9mgHCsz3CIsJLHGB95GJDtVaYXngoj2FL9FO0Iew0E1GMw1m
	fdnrYU/BVYaMH61JsGWisfhsg96RbeMHwzR1nabmI9N++lpFOL0qdT1HyihNdf/M+rSbjuSZggS
	I=
X-Gm-Gg: AZFdTZdgMQdCZjlp6RLABCThE0KjP+9xsLt39WIoY63OTQkflybs75izqtDrM2Y7kFO
	sgECVPnJ/wEEEYtFCQWd+BWGwWdBH3ss8ksSpZoZSC3ytq3WlEmHQCFtM4hIH0gERCXMAkp/7KN
	md9VT+qhwn9Xru6u0a+mYh8NCJWXw50BMnMclt8fJpmbbdbIA/1Vkwz/31tZGcJC+UFcSKRAwyV
	MXWb6lFHaqlFsTqTFooUjbkdv3W9yzuz9zDN0PMUEM3WASk56NCGLtN27xtLGty3OzEjrZv4gsV
	hBVKqjLSZsWLGm90z7gmWWbUlS5a+sVopmYu8fZzLj33Vx0MIGdYHo9PerGEFLjh2Oke6nsYmQF
	FUk3+D4Z1ZKp+apoJYh7Fr3FOpItAJ7dHIlKtOX0NtEIsr0QaejKqP3Ip40QV9bRizhV9rUi9tA
	Pb3XbQikwtcxlEQXzeAj/lv2sszPM+HOkttymosn5kRvd4cW+WF+EbrwZHFWEKRm1kh6n2v0pj
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3269892785a.45.1798402605315;
        Sun, 27 Dec 2026 12:16:45 -0800 (PST)
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3269887985a.45.1798402604850;
        Sun, 27 Dec 2026 12:16:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: sm8450-hdk: fix WiFi reception and
 board data
Date: Sun, 27 Dec 2026 22:16:33 +0200
Message-Id: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACJyMWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNz3eJcCxNTA92MlGzdHPNU3SQL41RT49Q0Q8vUFCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgDdirvlcgAAAA==
X-Change-ID: 20261227-sm8450-hdk-l7e-b83e53ef19ed
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ath11k@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=788;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AKMMf1gB7q+vfO+pi2wNQZrU1Bmuv1E+KMlVgb15v5A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIkPl97GhDWol2GAXDNPniWo/qR6h0y89ZXq
 ijcbtQYSTaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyJAAKCRCLPIo+Aiko
 1eRdB/4s9KXpJ9QxJ/rB+wdsU5j4GUAgGZZmYLGy1rBIrDJJRf93hFJ7h2Cgmz1OzjKef/25AnZ
 Nz3T5GpGIJRnb67rqOQPVrMNMF7qw/5b1VJc8j6wklrUa+vhX/vrr13gYnysqgDGEnL3pd86JoB
 wIAbqDaAkcLbd6OQH9qNx4PRnjJYy6RmbAvLLPEIzkNsv1AlvAxrzaTKu0c4y4bVPXjXmqSF05p
 hveIw4jT2BW0GjsABvoygsMK26C3lLekle+PB5x+r26pkxI88mvdFolyTSNXRMAtzUZMj7RR0DF
 02VlgQ5M/FIZFtgEWls42XtkjOFKmNo/zE+Bd9eH+LxSDiab
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: -IEdcF5_bPfSMobkalbt-adHHeW-aZUt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX7U99joPa5jDJ
 bYEuRF6EbbdcSS9ICV6JjMf3rZPoW1J5rHJVBnoHsg9UerGZwECTQNprLVHLa1v//+J9cMABEYr
 5wxa/NSyf65z+qSahtDtSOXMdA23s1qZg6cuK3uA7I50XM6BVe9jvEYIzCk0kq+bJ/Ax8c5Ee1/
 UVTbFCjdjq3ebj90loUbrGZJ4z+IVblZKD3DzrqqRDzDFysYDA4M/N5LkcDjHaHeTnDhiNkk0e/
 SBZ5VCM58fwrqLSahQ2IkXuz/vUPk9myjB10+nWYsJzOED5/U2a556DjttuubYEIsCqyWKF0Tid
 N/VWs91OzwomOj63AnaOLKfEkPcLBpNjdP210xjtn7gqrGW6h7Eyt4cbA611j1vMOWKEG9FrmjM
 QaPlZ/t/fuUJWCHVYfbLFVzosrIkZfVzVG8GyUrFKKG+ONGiWPDljuRNp1sxFDByMl8Y8NGDHMN
 UsYWpYCIv+IUU8Roqeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX1zEdU1oeXD4v
 wZoWjjdsGxKIyqm3aWJIX1grd8/tM/X8IrcmCMmC6hAk0VF7KsWcGzBAO+6reuSgCv83csLB3m7
 8UuqAfvkBa0Rf99d8Au2rEOOyFUB6ro=
X-Proofpoint-ORIG-GUID: -IEdcF5_bPfSMobkalbt-adHHeW-aZUt
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b31722e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=fAlN0B0Yb_kh15LOX2kA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_121647_700408_F85517CF 
X-CRM114-Status: UNSURE (   7.30  )
X-CRM114-Notice: Please train this message.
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

WiFi on the SM8450 HDK has very poor reception in the 2.4 GHz band, as
the supply of the RF front-end is not enabled. Fix that and specify the
calibration variant, so that the driver can select the board data for this
board.

The board file will be submitted to linux-firmware separately.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      arm64: dts: qcom: sm8450-hdk: keep the RF front-end supply enabled
      arm64: dts: qcom: sm8450-hdk: specify WiFi calibration variant

 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 9 +++++++++
 1 file changed, 9 insertions(+)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-sm8450-hdk-l7e-b83e53ef19ed

Best regards,
--  
With best wishes
Dmitry


