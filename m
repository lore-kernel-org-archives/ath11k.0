Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BB2606A336
	for <ath11k@archiver.kernel.org>; Sun, 27 Dec 2026 18:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4GP4hIXC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hudHOdJV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9C18bTB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fL8JUWrn+Zaj+ZmzTFLmUFTYh7VyZAlMX9u9K/2vZKY=; b=4GP4hIXC68KAD1
	EsIbieRuYhILbNxAlGEsVNOLumY3tuWFPgKCTSt/34x4tA4Z2q1WC2TXq9RDo0y8rTgN42qMss3yO
	Zhpl1fkn3WZydJle8yMoMbFFebRDm+eikw5vvimc21cSp8MSK98+CeLWSH0N6ePstLunMvvyV3n8u
	XTeUmzlcUmLHhucF8jNSpCds7r2WJduWkM1wYsSObG8/S1f8aGwWGMIFLzhFhzFiXmC/GCpxMJcqt
	qotjuFxbN4H8TLBJiBKz9VIu8KLgInBm0ogFMLfXPgq/J7F38kH9HIQypx1lsouULX4zq+OebIflL
	Vmjk3bRo1qCf4rN9ANyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtO8-00000001Dn0-1UtP;
	Sun, 27 Dec 2026 18:54:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtO5-00000001Dm6-3ocb
	for ath11k@lists.infradead.org;
	Sun, 27 Dec 2026 18:54:35 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlStZ071603
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fL8JUWrn+Zaj+ZmzTFLmUFTYh7VyZAlMX9u9K/2vZKY=; b=hudHOdJVNrHF9Vzo
	0/XyotjYtciezEU3Z+OjR0Svbk26+ZK0NE+ONP1IEQdmCDLt33hbTbRpx9LZhzX9
	cTlwh3eLIxnxvaSGYSywwoAbZff0SUaU6v3ZGbB7YGiEliQnnhSSNcDj2/Sg9Jxi
	zgSQRobXnKPckYwtXdmjUvt7uSsHl0bS/BlC0O1wXMuL3UcoCR42T39FJQsgeVld
	4abKOr9kSx0dF7LkRu5GCI+u8ZhScF3nU5bJSv9A7SlLg1sYVNd6dL9HhX7LMsfd
	rLZbu+cCzdLql8VcVSPdUk1GQyS6snNxTSq9FxhB6glKvOGcYAIh6RQTsXaL/JYI
	yYTrhg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0txfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 18:54:33 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso768806285a.3
        for <ath11k@lists.infradead.org>; Sun, 27 Dec 2026 10:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397672; x=1799002472; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fL8JUWrn+Zaj+ZmzTFLmUFTYh7VyZAlMX9u9K/2vZKY=;
        b=P9C18bTBPRCLHKW4IxI2raQNmId/UM8v82Nlskj0MFPQzkesCHwXjx1ATP64b0CbeQ
         FBZojtQgC5TxY5BzY9Up+l8qAzVqpfDR9pREExYBbM2ML6M5pc6i6rmaxdKI7YVzUCOz
         tdHfTmhgu+s2DaoGzctiutUEG9TxVqFA61KxwNKR7+sBOyGr44tMPxtjN/7cbjs3lhUO
         M23oMsYjcX1V90+sK3R+T1X4YELMymPLF3faE/jwuttupohmkcp8wYy/Up6vl2CsrdLF
         fmqex5nzR7vLwiIx5VpXZCV8iVubg3DZXWQ7FxsU8k7D3A5BSruMG3LAA2WarGIQN4He
         dgzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397672; x=1799002472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fL8JUWrn+Zaj+ZmzTFLmUFTYh7VyZAlMX9u9K/2vZKY=;
        b=jlgo2DBrfhj+LBcX2LS2JENBahPqOM7em9PVJrbKgVGV/91G+kRRW3EOBu689Siq7i
         X60B2MB7EOLYsaGtwVxjPUhOTzimJIcy8xaLTf3pR17QQ7ExJ9LQXGVhJqKwjgAq77oR
         VQT+d5nnJelZ0ZlsuynPOl/+FsFN3y+7QogwHX7P0FMbVaJjpfym7tyfabOVgS8z6Lik
         p5FqIQdStBWGTzESsf4o3JircG+VGyDKEt5sThraYEeDRChDzJqdU7JE2gBoaV4UnC3T
         dNwx0BTSIgy2aWCyg8ntp96U0TlFDnYO9kW5z7oGjRXC2ERri2eBnVmO+bY/31tmbZWO
         t82g==
X-Forwarded-Encrypted: i=1; AL+hErHB1B956TBh8iuATvgHRukUA22N9k6WIHll9fgNLs+mY4RodLroTDqlfvFI2YYITNFoCDKFpGo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFF5F6T6OdftA4T7arCa5vmSpHMOB/fsz/3LGND+eK8QLMpLEFn
	D664Cg+hJdFM6SheyBYhvUpoIqDC2JilolkFUF8VDAess8gtMxQig78BcXxxakefyv6hSfJ0YFD
	XaNYha9DQYU016MrEmbOD1u46tkmjXS8b5ylUfLR+GkRYgEIZ18tmv/kXGmdSwfDT
X-Gm-Gg: AZFdTZdxsmLCxovp5qIY07LGD0KAVhKgYMKSzJoy0D+ouThsoNWtZPiThm9O1DOjRfD
	n/atni9edrlmSks5W+aH4ZKVRJOMapXBxPx9VCRawvxX5nu7ry7mKAIKUb2ApbBlNGtHN+AV4Sj
	kaRFV9wMuaikqZYK7zTqVQHAY95W+a4augk/BKbZ/qx8eYXWW3/ZR7PQlxXZQxahzNmG7R9fsu2
	rvwS1ARJDn+2BPitex5XB4dRDInLZNfKlk9pOHjx5AEYmG1po8obrlOI2su+Nx3DsHLeDFnHkGV
	hn3hGskLf56M7DV5vvkd7uyWwiK9XMrJsE4FFbSt3JunwAbUfD197T1vuO+VDMta/LPb1E8/Tv7
	M6vSY/c4yJwFigngqFto7SvgV6vU+BtJpiS1ICyVPfve6YmGAU2xtCL52y2BcKGBJ6Eddxg8FOV
	NE0e9QSbDb/56BVAt+6MXsdDsaUE9fUlDSRd0pANoFcUK4or+5tAu8Wds1XgN02tfTxfaBcb2A
X-Received: by 2002:a05:620a:4443:b0:953:de73:4571 with SMTP id af79cd13be357-9562be12249mr3312847985a.52.1798397672142;
        Sun, 27 Dec 2026 10:54:32 -0800 (PST)
X-Received: by 2002:a05:620a:4443:b0:953:de73:4571 with SMTP id af79cd13be357-9562be12249mr3312844685a.52.1798397671674;
        Sun, 27 Dec 2026 10:54:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:02 +0200
Subject: [PATCH v3 1/5] wifi: ath11k: enable support for WCN6851
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sm8350-wifi-v3-1-855d557c8922@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6769;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8NrOYAsc96eVCTcHmHoNQ5Wj1kvG/YHHTEfhGPZPaSI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Pz0F42it8jL1LoRJOx9pftnYgghaDs+ZiG
 xgf6rVVkJaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFezwAKCRCLPIo+Aiko
 1eo0B/4kC6MTOiLgDRRHrMs6jdH+9SOOno2gOIxhxlY26H9B8BgZpy4EKkPTO9683tlY8ibEH3c
 /JhmtToibckopl0t4SdHap4KDAyyMP1piWOne5y+JoFNsd35fmWiImNc2Nga1efqa+CTZNADCHJ
 8LGtpjJxAN4vttRcycQ5AGLBnfcYnhPxpH5N/EvOBUhmNGG3JmFkX/oeXpOp1k9cqa+IohELXmN
 7NETMXvpNWeTQwY91tZuW9UfyLX7C9bFPePBnpQxTu5KgFT+5FxktXMwV9KFUmzFh9JaOoueFYE
 olbeFUu0OXD6pXB0JcggcXGmhYlHTpGY3cg6w55J2A2ZKtKX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b315ee9 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=1Ms6DnRdHleovX8mdIYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX2DvRdDB8/uKR
 jWtj3AAHfj5SsXfX453b8hugdyw46C3uWHseKIFNo7HdkPrvu6I9oaql4a9gg4JZFQEOq8jRdLr
 TuCz7Cdy9IFvRkoTy9n7gWmShmwnNfQT5yx74S/DHG2xBHkBw75lLawUwLU8Rt2OAaDix475Le7
 wwpa34srxvAwUPrpADz2qjvebuDBZB2MT5JqRtpxr+WvI77+GDg/53MEDoRaHzPjFI8Zj6pMg2D
 9rJvaQkhEUyCG7RNXeEalSo5E0DZXfttOvMBBKAOIkuCM1LBg9t93j+UCpGr3SRPrbY4I3jh/m2
 7+2gB2XW8/DlkouYf5F9Vg2CTzGCDO31Jt084X2+2GOJm7eisrYHh6vSGv4tHO7L/kX5kBhbCAA
 GXFb0pzH7gilB5BGNosDrNwiHvQY5lfyW1PLH7ckJeeWb4oJEUHP2uVaurQU0ho5BNejrdzXZ5P
 bdZ09iArClPXP+qBVRw==
X-Proofpoint-GUID: nN1M5JiJ8IiO6V8e1Fe2Olq12l4r7xg4
X-Proofpoint-ORIG-GUID: nN1M5JiJ8IiO6V8e1Fe2Olq12l4r7xg4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX5M5fWoi08dXZ
 Nc1RAMA2rA+WbnQJacXHHVNYG+GyPu0WA9vSG04EDVYUQpAzwZSkKNJJ5EQEpkh/zUqQkbFDZ7+
 fWQWEQ+3o8z59K4gpgxqmnNq5W+3czQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_105433_980107_D9ED9C48 
X-CRM114-Status: GOOD (  17.23  )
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

The WCN6851, found e.g. on SM8350 platforms, is an earlier version of
WCN6855 platform. It identifies itself as hw1.1. Copy WCN6855 hw 2.0
configuration to support hw1.1 version.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c | 97 ++++++++++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h |  1 +
 drivers/net/wireless/ath/ath11k/mhi.c  |  1 +
 drivers/net/wireless/ath/ath11k/pci.c  | 10 ++++
 drivers/net/wireless/ath/ath11k/pcic.c | 11 ++++
 5 files changed, 120 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce133244..ea8b488f7eb6 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -393,6 +393,103 @@ static const struct ath11k_hw_params ath11k_hw_params[] = {
 		.cfr_num_stream_bufs = 0,
 		.cfr_stream_buf_size = 0,
 	},
+	{
+		.name = "wcn6855 hw1.1",
+		.hw_rev = ATH11K_HW_WCN6855_HW11,
+		.fw = {
+			.dir = "WCN6855/hw1.1",
+			.board_size = 256 * 1024,
+			.cal_offset = 128 * 1024,
+		},
+		.max_radios = 3,
+		.bdf_addr = 0x4B0C0000,
+		.hw_ops = &wcn6855_ops,
+		.ring_mask = &ath11k_hw_ring_mask_qca6390,
+		.internal_sleep_clock = true,
+		.regs = &wcn6855_regs,
+		.qmi_service_ins_id = ATH11K_QMI_WLFW_SERVICE_INS_ID_V01_QCA6390,
+		.host_ce_config = ath11k_host_ce_config_qca6390,
+		.ce_count = 9,
+		.target_ce_config = ath11k_target_ce_config_wlan_qca6390,
+		.target_ce_count = 9,
+		.svc_to_ce_map = ath11k_target_service_to_ce_map_wlan_qca6390,
+		.svc_to_ce_map_len = 14,
+		.ce_ie_addr = &ath11k_ce_ie_addr_ipq8074,
+		.single_pdev_only = true,
+		.rxdma1_enable = false,
+		.num_rxdma_per_pdev = 2,
+		.rx_mac_buf_ring = true,
+		.vdev_start_delay = true,
+		.htt_peer_map_v2 = false,
+
+		.spectral = {
+			.fft_sz = 0,
+			.fft_pad_sz = 0,
+			.summary_pad_sz = 0,
+			.fft_hdr_len = 0,
+			.max_fft_bins = 0,
+			.fragment_160mhz = false,
+		},
+
+		.interface_modes = BIT(NL80211_IFTYPE_STATION) |
+					BIT(NL80211_IFTYPE_AP) |
+					BIT(NL80211_IFTYPE_P2P_DEVICE) |
+					BIT(NL80211_IFTYPE_P2P_CLIENT) |
+					BIT(NL80211_IFTYPE_P2P_GO),
+		.supports_monitor = false,
+		.full_monitor_mode = false,
+		.supports_shadow_regs = true,
+		.idle_ps = true,
+		.supports_sta_ps = true,
+		.coldboot_cal_mm = false,
+		.coldboot_cal_ftm = false,
+		.cbcal_restart_fw = false,
+		.fw_mem_mode = 0,
+		/*
+		 * Setting to 4 crashes the firmware
+		 * WLAN.HSP.1.1.c3-00200-QCAHSPSWPL_V1_V2_SILICONZ-1:
+		 * firmware crashed: MHI_CB_EE_RDDM
+		 */
+		.num_vdevs = 3,
+		.num_peers = 512,
+		.supports_suspend = true,
+		.hal_desc_sz = sizeof(struct hal_rx_desc_wcn6855),
+		.supports_regdb = true,
+		.fix_l1ss = false,
+		.credit_flow = true,
+		.hal_params = &ath11k_hw_hal_params_qca6390,
+		.supports_dynamic_smps_6ghz = false,
+		.alloc_cacheable_memory = false,
+		.supports_rssi_stats = true,
+		.fw_wmi_diag_event = true,
+		.current_cc_support = true,
+		.dbr_debug_support = false,
+		.global_reset = true,
+		.bios_sar_capa = &ath11k_hw_sar_capa_wcn6855,
+		.m3_fw_support = true,
+		.fixed_bdf_addr = false,
+		.fixed_mem_region = false,
+		.static_window_map = false,
+		.hybrid_bus_type = false,
+		.fixed_fw_mem = false,
+		.support_off_channel_tx = true,
+		.supports_multi_bssid = true,
+
+		.sram_dump = {
+			.start = 0x01400000,
+			.end = 0x0177ffff,
+		},
+
+		.tcl_ring_retry = true,
+		.tx_ring_size = DP_TCL_DATA_RING_SIZE,
+		.smp2p_wow_exit = false,
+		.support_fw_mac_sequence = true,
+		.support_dual_stations = true,
+		.pdev_suspend = false,
+		.cfr_support = false,
+		.cfr_num_stream_bufs = 0,
+		.cfr_stream_buf_size = 0,
+	},
 	{
 		.name = "wcn6855 hw2.0",
 		.hw_rev = ATH11K_HW_WCN6855_HW20,
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef2..29727ee94bfc 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -147,6 +147,7 @@ enum ath11k_hw_rev {
 	ATH11K_HW_QCA6390_HW20,
 	ATH11K_HW_IPQ6018_HW10,
 	ATH11K_HW_QCN9074_HW10,
+	ATH11K_HW_WCN6855_HW11,
 	ATH11K_HW_WCN6855_HW20,
 	ATH11K_HW_WCN6855_HW21,
 	ATH11K_HW_WCN6750_HW10,
diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68..c94546c367a7 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -393,6 +393,7 @@ int ath11k_mhi_register(struct ath11k_pci *ab_pci)
 		ath11k_mhi_config = &ath11k_mhi_config_qcn9074;
 		break;
 	case ATH11K_HW_QCA6390_HW20:
+	case ATH11K_HW_WCN6855_HW11:
 	case ATH11K_HW_WCN6855_HW20:
 	case ATH11K_HW_WCN6855_HW21:
 	case ATH11K_HW_QCA2066_HW21:
diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index a163168f3617..7043af933b44 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1035,6 +1035,15 @@ static int ath11k_pci_probe(struct pci_dev *pdev,
 		ath11k_pci_read_hw_version(ab, &soc_hw_version_major,
 					   &soc_hw_version_minor);
 		switch (soc_hw_version_major) {
+		case 1:
+			switch (soc_hw_version_minor) {
+			case 0x10:
+				ab->hw_rev = ATH11K_HW_WCN6855_HW11;
+				break;
+			default:
+				goto unsupported_wcn6855_soc;
+			}
+			break;
 		case 2:
 			switch (soc_hw_version_minor) {
 			case 0x00:
@@ -1330,5 +1339,6 @@ MODULE_LICENSE("Dual BSD/GPL");
 /* firmware files */
 MODULE_FIRMWARE(ATH11K_FW_DIR "/QCA6390/hw2.0/*");
 MODULE_FIRMWARE(ATH11K_FW_DIR "/QCN9074/hw1.0/*");
+MODULE_FIRMWARE(ATH11K_FW_DIR "/WCN6855/hw1.1/*");
 MODULE_FIRMWARE(ATH11K_FW_DIR "/WCN6855/hw2.0/*");
 MODULE_FIRMWARE(ATH11K_FW_DIR "/WCN6855/hw2.1/*");
diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc..8e73312ed435 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -85,6 +85,17 @@ static const struct ath11k_msi_config ath11k_msi_config[] = {
 		},
 		.hw_rev = ATH11K_HW_QCN9074_HW10,
 	},
+	{
+		.total_vectors = 32,
+		.total_users = 4,
+		.users = (struct ath11k_msi_user[]) {
+			{ .name = "MHI", .num_vectors = 3, .base_vector = 0 },
+			{ .name = "CE", .num_vectors = 10, .base_vector = 3 },
+			{ .name = "WAKE", .num_vectors = 1, .base_vector = 13 },
+			{ .name = "DP", .num_vectors = 18, .base_vector = 14 },
+		},
+		.hw_rev = ATH11K_HW_WCN6855_HW11,
+	},
 	{
 		.total_vectors = 32,
 		.total_users = 4,

-- 
2.47.3


