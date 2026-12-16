Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFAD606A327
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 05:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YM8jBs3t;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dfj/eAEb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9zNhurj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o50dK42G3wxwAsvA5ZeY5JkZbHMBallv1DlnX1kHY4A=; b=YM8jBs3tRSginJ
	9v0eMLd7Bv6exhlwFUOWtoXJTWLAUEYOT71dKdW/qTcVxGOETXQ2Ocf7XUmSvsbmDFrEAE5vI4kf0
	fqGEZjZK35dXYT6QBiKGbxKK+zpCfugWlS3n0gWLLxvTZkBiYFpoizGyr9fhEa7rphKI6fkcMRyUM
	phsA17CWkujzo4cujzlW+gkciIvAas5rPac/iNIRhAweZZcVJY+UUeScSN1UKbgTfSyl6x0HkIXc3
	7L/ITgJsEOhMc9HIsPMCW3MIg47UYNqikqQgBTKnaObKBJITHD32RqUmut2XYFzjKNnP43wQC/VCy
	QIWjwAwe6AGNUA/fG03A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhYC-0000000CU3v-0403;
	Wed, 16 Dec 2026 05:27:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY9-0000000CTzz-0zY6
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 05:27:38 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bISI1573650
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=o50dK42G3wx
	wAsvA5ZeY5JkZbHMBallv1DlnX1kHY4A=; b=dfj/eAEbb772uDZICzwezCHdZ+0
	IzVeSf8m3B43gibgxgU936fdNfw8TVEDMp0qPWFqbv5KFSUi29X5KI6WHi84yb02
	euoQwRhlYH8CO/oqZJgAnmTc6b//Dw4pHg5eQQQaidw94eEkC88CzE7Di82ryV3q
	CauJr6aPTGNYTRHzo/HcpIvu3aa7vA57YEiNk9jlJy0H3XNzayocZKhJ5dX3l8Jc
	nsji+3Dzh/Gk16XycEWWANjVAzbF5sT1I90mKp3AyTTjPEaLWIE/JV0Px7SZGBuI
	UA2vHogqwoMWR/dc31rFYp2tqenjIKVQPy72XJPp7H75Y0F8dZLRrSA4ryQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8u2b4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:36 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1478730a91.1
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 21:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398855; x=1798003655; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o50dK42G3wxwAsvA5ZeY5JkZbHMBallv1DlnX1kHY4A=;
        b=d9zNhurj1POqspFVLYiQAiJoc7bcrSHnKaQ3n0Y41o3P6YlmF5gF9AhnXohu1knwMW
         omiMIcGIuKf6d6nMOASLn7lGeoa5Csej3y8siN9L6LdKJQ6xS0RoOALdMG88JbOgVjfp
         /VdO5dwxi0eZP49CYnlSUfwGkGT/vD6RmzSAdcPXVs2bqzlSa7DMxauUoXwvpXczKy5X
         rZZZ6AMi2ZGYgMJZCqtTijzITLo06T4ts4zggb72Eneo2sY0Tkalw8+sTtVWVePfMTmS
         6vVMSQ0nu5fonhC6pBfElhcfN9CI8T6xTEeT41zxEbaBzZ1tactV39tLKKTdzwXTYlAm
         19jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398855; x=1798003655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o50dK42G3wxwAsvA5ZeY5JkZbHMBallv1DlnX1kHY4A=;
        b=DQWiSYMKAbDwUi3bJS7GVuqw2UcsSpGuerenksKkpAmsCCq5tbkxuXu3EFTFeWQFh4
         C2Um3EReBoi5Jp8b7qIOmOSY7raDoYxoTV7QKmtmbRFFuhyBuexJRCdF5ELpVWSCwD8p
         nTjSqKtIJCBQX/2n6AgH9i3sBLCgIXr2tOFE1I/GFPzcP1L2bz8b6WIIE62H3kCmm26A
         rcwmRriZKQq/axFT+5kIDkJte8fTmVVmGPSryE143WOg7gXlrLEFAysMIX/47bXrHuVt
         mOvyd0oP+NVdYhqOeLBAJ+MJUgtGf4jdv+tGqry9VXaiZA7xpLDPFC2A19CROvsgm5F5
         GCcQ==
X-Forwarded-Encrypted: i=1; AL+hErGmzUayXJsZ0T+t8BdREPeFcnwoGYLNLP0u7tglvtfjd+TerPBg/0FYjc9kX9/hiV+cI/npc3Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uHSOr5KreM4gIbXklSSDXa9/dLNFtgn1mreJ/8jrmrtHoNDVKOk
	WaC8PTTsi8xNipwWuFyTPcAWZfDyZp/3+P7QNcTa3SKy+psPnFaUvPua9siVBEoaa/TvFH77NcH
	KLBbmkhpCXaWG8WP88o1Czwrvl550LVaROqE6VjKlOOIh+o48oETCscpf0LkAucWm
X-Gm-Gg: AZFdTZcQv6nkxa7gj39DvRJVc6vlcLuDIS3e526TL7bCuiPqYxzHVGfesGxwxhHczPt
	uiF02HrAJoYJvt5QTSY2KKfys0BAdFRKpMWHXbsHVJynp3PMRQgR2FcfyJpW2QvqaJDP8289Nlx
	mvVdiQpGW5n7lKtU9+PG2FZcu1+DdYdWgS9w8CH1QqKjt3Ln4e19goglCijDWPHtq1Fvee7sWZ+
	pnmIMs37+59xvvlXBTTDfiuXgfooL9ebAK6hBlLXkQVT4y4TUDvMlfx4RlH/zHP87iCZoMN26cl
	ABy1fZvGscx/EYNJc7qDNjQB6SasQPvQtSytJIhlwLBTY7x1PeciAcZavI/BjTAG/Es9gJFyyQy
	oejGeRxXJZ/K9ABoKKo/YtK/bQMEO/bV97p/zxkj/LpqSvkRXjId+8ZCv4Y7lsqg9kPJg3w0zpy
	cC9climYc0p2f6S8FmpKbETHyW9lUaImR+4UidyOhbwc9dtX8=
X-Received: by 2002:a17:90b:41:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b94c736a08mr803348a91.7.1797398854986;
        Tue, 15 Dec 2026 21:27:34 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b94c736a08mr803326a91.7.1797398854289;
        Tue, 15 Dec 2026 21:27:34 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:34 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 5/7] wifi: ath11k: drop CAC RX traffic only on the CAC channel
Date: Wed, 16 Dec 2026 13:27:16 +0800
Message-Id: <20261216052718.796129-6-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b222148 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=Ex_f67EiARgg8PTyjsUA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: FmeOzBw0HxpQt1NgyQ9nE9p7wWv8n5Ls
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX8s/LWBdSMVEe
 4TbBOQN8dgbhrdxXjwPD5blogIEeRYgAQYQafUzUJTQUsg5TY49542QvIt/ryT1XMqq0iQHNnlb
 EsjXnh3l9dz9GuGQDmgfHRJ7RLWkYvs=
X-Proofpoint-ORIG-GUID: FmeOzBw0HxpQt1NgyQ9nE9p7wWv8n5Ls
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX719leySYOmqQ
 MUIQ7Hm9fK0UsZdm85LG1USawk2rNT0UHzFnkUfzLE0zgLsVQX5zZ0xwGiCbxmku66iwS9kurKR
 pfc6JMP4EnXFnDq1hOo+nOoaUkhWHS9QUa90vpzN5fLvb0l5hWmyNH3jZ0/ebEW9MhrHRzM9f2A
 jlJVPq4nBdhv/UrMus63oZpRCDg4jizlEelWalWc759MZmd/8h0Qtyf+Yoruv7MhN+AyWeCdiHV
 Chxbzw+LABYMBCC6BqiEoTGap5dyfW809EAJnZSnz7hrpOzGz1Od6z8cA5EQOg8vAZHD8dUE5zv
 YXBI/7OTeB/u9EB5rBUxCQ1cNpyYSDz96L8YhRfi4WvrmuYjK1ReB6kYt7cliLmiWJeBGCL6neG
 kd4Ukdz23v5CBdrGSTVcxjQ41w13VYgxF4oGkP1seKJ5ZhuBLLw2UrfYAlQTz8QgpRkY+6nNTrm
 eOqaYiiRSD0rbMWJfyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212737_401912_FFC4FE94 
X-CRM114-Status: GOOD (  19.52  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k currently drops all RX traffic while CAC is running, blocking
the concurrent non-DFS AP.

For devices with support_dual_stations enabled, restrict suppression
to the active CAC frequency. Preserve conservative drops when frequency
cannot be resolved and retain the existing all-RX CAC drop on devices
without this capability.

Use a common descriptor-frequency decision for the normal REO, RX-error
and WBM paths. Drop unknown-frequency frames before RX processing rather
than using the radio-wide fallback channel to identify concurrent traffic.

Filter management frames using the final RX status frequency after band
resolution. For 2.4 GHz and 5 GHz this is derived from the channel
number, so filtering does not require firmware to populate chan_freq
outside the 6 GHz band.

Allow TX-power queries for non-CAC vifs on devices with
support_dual_stations enabled, while blocking queries for the vif
performing CAC. Preserve the radio-wide guard on devices without this
capability. The firmware power measurement remains pdev-wide.

Discard remaining buffers when dropping a multi-buffer MSDU. Share the
normal REO continuation-chain cleanup with coalescing allocation failures,
where the caller retains ownership of the first buffer. In the
WBM NULL-queue error path, reuse the scatter cleanup based on MSDU length
and error source/code rather than the continuation flags available in
the normal REO path. Keep fragment and single-buffer handling unchanged.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c  |  17 +++
 drivers/net/wireless/ath/ath11k/core.h  |   1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 134 ++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/mac.c   |   9 +-
 drivers/net/wireless/ath/ath11k/wmi.c   |  12 ++-
 5 files changed, 136 insertions(+), 37 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f4..4400a429015f 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -24,6 +24,23 @@ EXPORT_SYMBOL(ath11k_debug_mask);
 module_param_named(debug_mask, ath11k_debug_mask, uint, 0644);
 MODULE_PARM_DESC(debug_mask, "Debugging mask");
 
+bool ath11k_core_is_cac_freq(struct ath11k *ar, u32 freq)
+{
+	u32 cac_center_freq1;
+	u32 cac_freq;
+
+	if (!freq || !test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags))
+		return false;
+
+	cac_freq = READ_ONCE(ar->cac_freq);
+	cac_center_freq1 = READ_ONCE(ar->cac_center_freq1);
+
+	if (freq == cac_freq)
+		return true;
+
+	return cac_center_freq1 && freq == cac_center_freq1;
+}
+
 static unsigned int ath11k_crypto_mode;
 module_param_named(crypto_mode, ath11k_crypto_mode, uint, 0644);
 MODULE_PARM_DESC(crypto_mode, "crypto mode: 0-hardware, 1-software");
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 1c394de8b365..770064dae718 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1296,6 +1296,7 @@ int ath11k_core_suspend(struct ath11k_base *ab);
 int ath11k_core_suspend_late(struct ath11k_base *ab);
 void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab);
 bool ath11k_core_coldboot_cal_support(struct ath11k_base *ab);
+bool ath11k_core_is_cac_freq(struct ath11k *ar, u32 freq);
 
 const struct firmware *ath11k_core_firmware_request(struct ath11k_base *ab,
 						    const char *filename);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 707db7c73be2..85fcd1fb7724 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1553,6 +1553,41 @@ static bool ath11k_dp_rx_parse_pkt_freq(u32 rx_metadata,
 	return false;
 }
 
+static u32 ath11k_dp_rx_get_pkt_freq(u32 rx_metadata)
+{
+	enum nl80211_band band;
+	u32 freq;
+
+	if (!ath11k_dp_rx_parse_pkt_freq(rx_metadata, &band, &freq))
+		return 0;
+
+	return freq;
+}
+
+static u32 ath11k_dp_rx_h_pkt_freq(struct ath11k_base *ab,
+				   struct hal_rx_desc *desc)
+{
+	u32 rx_metadata;
+
+	rx_metadata = ath11k_dp_rx_h_msdu_start_freq(ab, desc);
+	return ath11k_dp_rx_get_pkt_freq(rx_metadata);
+}
+
+static bool ath11k_dp_rx_cac_drop(struct ath11k *ar,
+				  struct hal_rx_desc *desc)
+{
+	u32 freq;
+
+	if (likely(!test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)))
+		return false;
+
+	if (!ar->ab->hw_params.support_dual_stations)
+		return true;
+
+	freq = ath11k_dp_rx_h_pkt_freq(ar->ab, desc);
+	return !freq || ath11k_core_is_cac_freq(ar, freq);
+}
+
 static
 struct htt_ppdu_stats_info *ath11k_dp_htt_get_ppdu_desc(struct ath11k *ar,
 							u32 ppdu_id)
@@ -1786,6 +1821,24 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_drop_msdu_chain(struct sk_buff_head *msdu_list,
+					 struct sk_buff *msdu)
+{
+	struct ath11k_skb_rxcb *rxcb;
+	bool is_continuation;
+
+	while (msdu) {
+		rxcb = ATH11K_SKB_RXCB(msdu);
+		is_continuation = rxcb->is_continuation;
+
+		dev_kfree_skb_any(msdu);
+		if (!is_continuation)
+			return;
+
+		msdu = __skb_dequeue(msdu_list);
+	}
+}
+
 static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 				      struct sk_buff_head *msdu_list,
 				      struct sk_buff *first, struct sk_buff *last,
@@ -1832,15 +1885,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
 	if (space_extra > 0 &&
 	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
-		/* Free up all buffers of the MSDU */
-		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
-			rxcb = ATH11K_SKB_RXCB(skb);
-			if (!rxcb->is_continuation) {
-				dev_kfree_skb_any(skb);
-				break;
-			}
-			dev_kfree_skb_any(skb);
-		}
+		ath11k_dp_rx_drop_msdu_chain(msdu_list, __skb_dequeue(msdu_list));
 		return -ENOMEM;
 	}
 
@@ -2656,12 +2701,13 @@ static void ath11k_dp_rx_process_received_packets(struct ath11k_base *ab,
 	}
 
 	ar = ab->pdevs[mac_id].ar;
-	if (unlikely(test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags))) {
-		__skb_queue_purge(msdu_list);
-		return;
-	}
 
 	while ((msdu = __skb_dequeue(msdu_list))) {
+		if (unlikely(ath11k_dp_rx_cac_drop(ar, (void *)msdu->data))) {
+			ath11k_dp_rx_drop_msdu_chain(msdu_list, msdu);
+			continue;
+		}
+
 		ret = ath11k_dp_rx_process_msdu(ar, msdu, msdu_list, &rx_status);
 		if (unlikely(ret)) {
 			ath11k_dbg(ab, ATH11K_DBG_DATA,
@@ -3794,12 +3840,12 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 		goto exit;
 	}
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
+	rx_desc = (struct hal_rx_desc *)msdu->data;
+	if (unlikely(ath11k_dp_rx_cac_drop(ar, rx_desc))) {
 		dev_kfree_skb_any(msdu);
 		goto exit;
 	}
 
-	rx_desc = (struct hal_rx_desc *)msdu->data;
 	msdu_len = ath11k_dp_rx_h_msdu_start_msdu_len(ar->ab, rx_desc);
 	if ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE) {
 		hdr_status = ath11k_dp_rx_h_80211_hdr(ar->ab, rx_desc);
@@ -3938,16 +3984,26 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 	return tot_n_bufs_reaped;
 }
 
-static void ath11k_dp_rx_null_q_desc_sg_drop(struct ath11k *ar,
-					     int msdu_len,
+static bool ath11k_dp_rx_null_q_desc_sg_drop(struct ath11k *ar,
+					     struct sk_buff *msdu,
 					     struct sk_buff_head *msdu_list)
 {
+	struct hal_rx_desc *desc = (struct hal_rx_desc *)msdu->data;
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 	struct sk_buff *skb, *tmp;
-	struct ath11k_skb_rxcb *rxcb;
+	u16 msdu_len;
 	int n_buffs;
 
-	n_buffs = DIV_ROUND_UP(msdu_len,
-			       (DP_RX_BUFFER_SIZE - ar->ab->hw_params.hal_desc_sz));
+	if (rxcb->is_frag)
+		return false;
+
+	msdu_len = ath11k_dp_rx_h_msdu_start_msdu_len(ar->ab, desc);
+	if (msdu_len + hal_rx_desc_sz <= DP_RX_BUFFER_SIZE)
+		return false;
+
+	msdu_len -= DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
+	n_buffs = DIV_ROUND_UP(msdu_len, DP_RX_BUFFER_SIZE - hal_rx_desc_sz);
 
 	skb_queue_walk_safe(msdu_list, skb, tmp) {
 		rxcb = ATH11K_SKB_RXCB(skb);
@@ -3960,6 +4016,21 @@ static void ath11k_dp_rx_null_q_desc_sg_drop(struct ath11k *ar,
 			n_buffs--;
 		}
 	}
+
+	return true;
+}
+
+static void ath11k_dp_rx_wbm_cac_drop(struct ath11k *ar,
+				      struct sk_buff *msdu,
+				      struct sk_buff_head *msdu_list)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+
+	if (rxcb->err_rel_src == HAL_WBM_REL_SRC_MODULE_REO &&
+	    rxcb->err_code == HAL_REO_DEST_RING_ERROR_CODE_DESC_ADDR_ZERO)
+		ath11k_dp_rx_null_q_desc_sg_drop(ar, msdu, msdu_list);
+
+	dev_kfree_skb_any(msdu);
 }
 
 static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
@@ -3975,12 +4046,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	msdu_len = ath11k_dp_rx_h_msdu_start_msdu_len(ar->ab, desc);
 
-	if (!rxcb->is_frag && ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE)) {
-		/* First buffer will be freed by the caller, so deduct it's length */
-		msdu_len = msdu_len - (DP_RX_BUFFER_SIZE - hal_rx_desc_sz);
-		ath11k_dp_rx_null_q_desc_sg_drop(ar, msdu_len, msdu_list);
+	if (ath11k_dp_rx_null_q_desc_sg_drop(ar, msdu, msdu_list))
 		return -EINVAL;
-	}
 
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, desc);
 	if (!ath11k_dp_rx_h_attn_msdu_done(rx_attention)) {
@@ -4164,6 +4231,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 	struct hal_srng *srng;
 	struct sk_buff *msdu;
 	struct sk_buff_head msdu_list[MAX_RADIOS];
+	struct sk_buff_head *msdus;
 	struct ath11k_skb_rxcb *rxcb;
 	u32 *rx_desc;
 	int buf_id, mac_id;
@@ -4258,14 +4326,18 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		}
 
 		ar = ab->pdevs[i].ar;
+		msdus = &msdu_list[i];
 
-		if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-			__skb_queue_purge(&msdu_list[i]);
-			continue;
-		}
+		while ((msdu = __skb_dequeue(msdus)) != NULL) {
+			rxcb = ATH11K_SKB_RXCB(msdu);
 
-		while ((msdu = __skb_dequeue(&msdu_list[i])) != NULL)
-			ath11k_dp_rx_wbm_err(ar, napi, msdu, &msdu_list[i]);
+			if (unlikely(ath11k_dp_rx_cac_drop(ar, rxcb->rx_desc))) {
+				ath11k_dp_rx_wbm_cac_drop(ar, msdu, msdus);
+				continue;
+			}
+
+			ath11k_dp_rx_wbm_err(ar, napi, msdu, msdus);
+		}
 	}
 	rcu_read_unlock();
 done:
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index cdd0b4a1d931..2546112c7961 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4132,6 +4132,7 @@ static int ath11k_mac_handle_get_txpower(struct ath11k *ar,
 					 struct ieee80211_vif *vif,
 					 int *dbm)
 {
+	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_fw_stats_pdev *pdev;
 	int ret;
@@ -4144,10 +4145,12 @@ static int ath11k_mac_handle_get_txpower(struct ath11k *ar,
 	 */
 	lockdep_assert_held(&ar->conf_mutex);
 
-	/* Firmware doesn't provide Tx power during CAC hence no need to fetch
-	 * the stats.
+	/*
+	 * Avoid firmware power queries for vifs in CAC. Keep the radio-wide
+	 * guard on hardware without dual-channel support.
 	 */
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags))
+	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags) &&
+	    (!ab->hw_params.support_dual_stations || arvif->cac_running))
 		return -EAGAIN;
 
 	ret = ath11k_mac_get_fw_stats(ar, ar->pdev->pdev_id, 0,
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 3c423bbaa574..958050a17c8a 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7658,9 +7658,8 @@ static void ath11k_mgmt_rx_event(struct ath11k_base *ab, struct sk_buff *skb)
 		goto exit;
 	}
 
-	if ((test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) ||
-	    (rx_ev.status & (WMI_RX_STATUS_ERR_DECRYPT |
-	    WMI_RX_STATUS_ERR_KEY_CACHE_MISS | WMI_RX_STATUS_ERR_CRC))) {
+	if (rx_ev.status & (WMI_RX_STATUS_ERR_DECRYPT |
+	    WMI_RX_STATUS_ERR_KEY_CACHE_MISS | WMI_RX_STATUS_ERR_CRC)) {
 		dev_kfree_skb(skb);
 		goto exit;
 	}
@@ -7698,6 +7697,13 @@ static void ath11k_mgmt_rx_event(struct ath11k_base *ab, struct sk_buff *skb)
 		status->freq = ieee80211_channel_to_frequency(rx_ev.channel,
 							      status->band);
 
+	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags) &&
+	    (!ab->hw_params.support_dual_stations ||
+	     !status->freq || ath11k_core_is_cac_freq(ar, status->freq))) {
+		dev_kfree_skb(skb);
+		goto exit;
+	}
+
 	status->signal = rx_ev.snr + ATH11K_DEFAULT_NOISE_FLOOR;
 	status->rate_idx = ath11k_mac_bitrate_to_idx(sband, rx_ev.rate / 100);
 
-- 
2.25.1


