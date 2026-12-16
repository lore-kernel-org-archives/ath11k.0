Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17126606A32F
	for <ath11k@archiver.kernel.org>; Wed, 16 Dec 2026 05:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LD7EoKUV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPWUwS2p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQo18klH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=; b=LD7EoKUVVtiNVJ
	es/1JrfDAMpoYwCK3YYgAhC0QiHlDa22sHlpFuEb3uaomTnh4ryOGupIGKzUd5QILPAiJCTws/Uhg
	LEroq6j7v4siYsBeZIcSkx0TzugqT+NQaWPAuSluS2Wm6Bbtf95D4suUCe6V1zGIe5vI1Lr81Yrn5
	R7j7jNBZNMdFzCuhA7dbXoCl922QvP4b3zb99tm9AaGH8T9nsbqRsb8VW5EbDUar2ILHMfunu12aZ
	dIzfRNVYAo6IWS3wmJeoXDJIWNXr7S90+Y0OdIm9haHyUWT3KhyQCcunXvI+FogNq/oERdXM4aDEl
	+hhW+Bymw5s92PWC4RNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY6-0000000CTy9-3Gwi;
	Wed, 16 Dec 2026 05:27:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhY4-0000000CTvn-2hIA
	for ath11k@lists.infradead.org;
	Wed, 16 Dec 2026 05:27:33 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG4dZfX3323452
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JvvtDomAhsu
	rHOc0a8Flkg83MsZgVlsi/CknwT9r18s=; b=LPWUwS2p96vmxok664NiAyhQrA3
	PTOJua6dtpW1DJiGwje8/0soezOaslFzMpge3TZB5vKYRl+jO5a3hlaN601T6aPM
	9Y8Bj6hpqWrmUAI1GpndyySvgM8PSaewD5STdEVRFqDrANGjyu1O+9W6P9Kl0E5X
	0cBjS7QTTQIYEoDZVi3ZBYL18PdBjdebtCERS471PbcXHR40mrE6hqi7SD8uVqkE
	1cvwcVPZ6Vlem7sCW3WMnO15TDX3OQ/MvKK0jtaD3T2kvmbnpGht7FMVQ78HUc48
	PFYEk1pwWGGhHpA0HebGDp2qUv8Zipa9e3h1b2QN7An24qojYoNo0UhW7pg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs0qng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 16 Dec 2026 05:27:31 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1316d6d59so1578231a12.0
        for <ath11k@lists.infradead.org>; Tue, 15 Dec 2026 21:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398851; x=1798003651; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=gQo18klHUYE8h4GW4wxRDPNP9Z4FvW5LM0QiCcOn5ZTXoiUbI7rVw3K7eaAz4AfTKI
         ifIGJ3wXKaqgAimEBtO/TptIuTSS37uaXjRp017t8JKkNQ99nFDGdOyiYi7kCIL6IdDj
         nd7HMAxysXzZ1yCsi0kT2dbUth6C7mHPAh5Tj8sHpbBqtIEP9FKiLe7hkp03TKR1ZwW2
         iDZuS2xNEyBgpi0Tp0vwhAS3wehK6ylxPliq2rTvCzPpmyvKT5ocEw1d5vvzq4+AuwuQ
         YuaEU5ah36Qx1yF2BDnG9W4UmLIlYZ9eGnMhflGIA3kWHRdTdJJSnsGerXJhzovVQHuQ
         lMqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398851; x=1798003651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=FyOBI+SfYxGpB1F1I4aGnyfvkW5iCJ1fWbDerXj+gMZ8IM9aseO8fgP/tvbSYvR4vB
         /AuqG7YKcGT3PRldTYnfX30alIZHDx6nEZj2WHy0COUlrK3/NKXyV/kD2j9Eh5hXCp74
         myrD0RTA+2fzIF+2iAwe3/RAp7mSIOzhQMbhGpVBNVjO24Zakm0MIFY8xhlPXTPm6iVw
         VfttMQrb6QqCaSFBB/8bY2w2zV9MijChO5EqaJ4S1CjzAOQismD0ekymzuxez3U5cZZz
         GcZVb/xi9YocOGxcx93nbL8TnPmDgw+bJYKrTkHwqF62jeyrD1TG1VPR5/xgc/TMtUMV
         Qa+g==
X-Forwarded-Encrypted: i=1; AL+hErG1B72Xr7dUIJVX6M0Wgaa/fplMq7JK6LKtXOoYSing/8pdh5muUMetsT9cMuj/QwLiM69BF4Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uF1leSgk/lWeugvDjpBFomlY4Af3Kdho5ydzD0+l9rI08QKJFSH
	ivKIeMY6KvvInSmPl0EbwMVjdrGpZEtr/Erq18HTFQAjQAX6DLhMJ/K4gK6Pyo1G8ed67V5liL4
	tK0sgH1uvASTZkvnquVsXfVYTqwr2YapgXgJGD3N/32F5NI9em01xQ0KBZ8062cx8t8ZulFZQ
X-Gm-Gg: AZFdTZfCdybQJsjLTUbq7kMQNqkVkie46wLu9dE3tvlvHyiDwXwFf7oH5+QRa7+KiCp
	4PKcef+scA+5EX+hc2yAVmaFR+L6iHJaoWvgNRgBldR21vJfDX/uSR35MJg/bOFlzGZH+4ZWqzR
	pvi3M9dThzRQ7cq3k9XguetpYUq1K17A2fWEkZXPaOSqz8bHMeQnpORRzmGTXpJANb7/M7ysJ5B
	+XwCC89ND64ZVdVbWXyT+fnMVC/AUnUFeiaRMlHmsTWy3gDQrNXsobqQrAL2HCINe2xtpy53wsJ
	WmH4fe5/d2B+Ioi99RWiuUk8BOOAxS4a67zWkMuJ8KQEJp6guE2e7gouaPcwa+i6vg+sI3O6LDS
	h1RZq1tMo4UW82OSAeoy54ZRtAEcVrUmeUplJqSQZzXtpqD1oXsbS/iVWXnOzylzBHGnkfqdgWy
	nUnLuInWZiXHgoTD8ScVAqAdzNRq/HU+/mPmg0iMlWH0Wv41I=
X-Received: by 2002:a05:6a20:7fa5:b0:3e2:86b6:9be8 with SMTP id adf61e73a8af0-4285fb9420amr1126849637.35.1797398850360;
        Tue, 15 Dec 2026 21:27:30 -0800 (PST)
X-Received: by 2002:a05:6a20:7fa5:b0:3e2:86b6:9be8 with SMTP id adf61e73a8af0-4285fb9420amr1126830637.35.1797398849778;
        Tue, 15 Dec 2026 21:27:29 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:29 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 3/7] wifi: ath11k: factor RX frequency parsing and fix 6 GHz fallback
Date: Wed, 16 Dec 2026 13:27:14 +0800
Message-Id: <20261216052718.796129-4-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b222143 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=cZSO7cj5C3EPjGK9pdQA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: GLGUj2RtNSe_Kb_HknUlNxw7udTCRMJe
X-Proofpoint-GUID: GLGUj2RtNSe_Kb_HknUlNxw7udTCRMJe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX/eLsaQZm6n6Q
 qK4gQgEKiWTJaaPjg/KqpRjFQG70jwQpDc55zVaPV/qwHG2SMo9e4cXEkjCPb/nXkJuyr8g0M/P
 o3l2HYgU1khoojdroasdafSIuNHvFIk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX/AhIatZjeRwZ
 WKkUZObktiUSsoK79GyvVmEk/+pYnV4hE3pN896zMfkH4c1a/Srb4HnrLzPxu3q1Mtg0Y5VJ7+O
 TUmMdKMBMKXZjlBKNmHvEgX627KdNLUDinE+ZRa5d81mX0BHg4sOGpYpGsJ37sXWtk7bv69QQf8
 MYBt/1xCSd8ksz5tj7RiTRRSYpP7IDDwq7WHueEc8bhIRIDSuBOkdnWR5dzQG2T0Lt5xUsMvxfn
 azqd12X3gArEURzEZWreEMnOG5Zc2cCMQwT+hZwBX7OcP30So+2PISHwsmtA9THzJn9tWLCqF/F
 5Zp7eLkKtCVxEZ63R1e3fFj7z7V4fcAQFGlV0VkLMviGY4o4MyFWYveDqM4RtgShryP5OxtRMIz
 zr6Im5sHydbpvAW7lNuTtJg7uXjpZ7fCg/308s6Pr2Z02vUDVIiD0Z4BETVBOPqJTjPbc/hvCjP
 LFltVMIKBqdyteyUV4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212732_811705_C99A1F74 
X-CRM114-Status: GOOD (  16.45  )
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

Factor the descriptor frequency parsing out of ath11k_dp_rx_h_ppdu()
into ath11k_dp_rx_parse_pkt_freq() to separate band and frequency
interpretation from PPDU status handling.

Name the 2.4 GHz and 5 GHz channel bounds and use them consistently in
data and management RX band resolution.

When descriptor metadata is unavailable, set the RX status frequency
directly from ar->rx_channel. The previous fallback converted the
channel number only outside the 6 GHz band and left its frequency at
zero for a 6 GHz fallback channel. Preserve an unknown frequency when
neither descriptor metadata nor a fallback channel is available.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: 9d6ae1f5cf73 ("ath11k: fix packet drops due to incorrect 6 GHz freq value in rx status")
Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h  |  3 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 56 +++++++++++++++++--------
 drivers/net/wireless/ath/ath11k/wmi.c   |  6 ++-
 3 files changed, 45 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef2..145b8905cfa9 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -589,6 +589,9 @@ struct ath11k_sta {
 #define ATH11K_MIN_6G_FREQ 5925
 #define ATH11K_MAX_6G_FREQ 7115
 #define ATH11K_NUM_CHANS 102
+#define ATH11K_MIN_2G_CHAN 1
+#define ATH11K_MAX_2G_CHAN 14
+#define ATH11K_MIN_5G_CHAN 36
 #define ATH11K_MAX_5G_CHAN 177
 
 enum ath11k_state {
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..707db7c73be2 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1522,6 +1522,37 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
+static bool ath11k_dp_rx_parse_pkt_freq(u32 rx_metadata,
+					enum nl80211_band *band,
+					u32 *freq)
+{
+	u32 center_freq = rx_metadata >> 16;
+	u8 channel_num = rx_metadata;
+
+	if (center_freq >= ATH11K_MIN_6G_FREQ &&
+	    center_freq <= ATH11K_MAX_6G_FREQ) {
+		*band = NL80211_BAND_6GHZ;
+		*freq = center_freq;
+		return true;
+	}
+
+	if (channel_num >= ATH11K_MIN_2G_CHAN &&
+	    channel_num <= ATH11K_MAX_2G_CHAN) {
+		*band = NL80211_BAND_2GHZ;
+		*freq = ieee80211_channel_to_frequency(channel_num, *band);
+		return true;
+	}
+
+	if (channel_num >= ATH11K_MIN_5G_CHAN &&
+	    channel_num <= ATH11K_MAX_5G_CHAN) {
+		*band = NL80211_BAND_5GHZ;
+		*freq = ieee80211_channel_to_frequency(channel_num, *band);
+		return true;
+	}
+
+	return false;
+}
+
 static
 struct htt_ppdu_stats_info *ath11k_dp_htt_get_ppdu_desc(struct ath11k *ar,
 							u32 ppdu_id)
@@ -2385,9 +2416,10 @@ static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 static void ath11k_dp_rx_h_ppdu(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 				struct ieee80211_rx_status *rx_status)
 {
-	u8 channel_num;
-	u32 center_freq, meta_data;
 	struct ieee80211_channel *channel;
+	enum nl80211_band band;
+	u32 meta_data;
+	u32 freq;
 
 	rx_status->freq = 0;
 	rx_status->rate_idx = 0;
@@ -2398,34 +2430,22 @@ static void ath11k_dp_rx_h_ppdu(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 	rx_status->flag |= RX_FLAG_NO_SIGNAL_VAL;
 
 	meta_data = ath11k_dp_rx_h_msdu_start_freq(ar->ab, rx_desc);
-	channel_num = meta_data;
-	center_freq = meta_data >> 16;
 
-	if (center_freq >= ATH11K_MIN_6G_FREQ &&
-	    center_freq <= ATH11K_MAX_6G_FREQ) {
-		rx_status->band = NL80211_BAND_6GHZ;
-		rx_status->freq = center_freq;
-	} else if (channel_num >= 1 && channel_num <= 14) {
-		rx_status->band = NL80211_BAND_2GHZ;
-	} else if (channel_num >= 36 && channel_num <= 177) {
-		rx_status->band = NL80211_BAND_5GHZ;
+	if (ath11k_dp_rx_parse_pkt_freq(meta_data, &band, &freq)) {
+		rx_status->band = band;
+		rx_status->freq = freq;
 	} else {
 		spin_lock_bh(&ar->data_lock);
 		channel = ar->rx_channel;
 		if (channel) {
 			rx_status->band = channel->band;
-			channel_num =
-				ieee80211_frequency_to_channel(channel->center_freq);
+			rx_status->freq = channel->center_freq;
 		}
 		spin_unlock_bh(&ar->data_lock);
 		ath11k_dbg_dump(ar->ab, ATH11K_DBG_DATA, NULL, "rx_desc: ",
 				rx_desc, sizeof(struct hal_rx_desc));
 	}
 
-	if (rx_status->band != NL80211_BAND_6GHZ)
-		rx_status->freq = ieee80211_channel_to_frequency(channel_num,
-								 rx_status->band);
-
 	ath11k_dp_rx_h_rate(ar, rx_desc, rx_status);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cb..38c91b92ad6b 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7672,9 +7672,11 @@ static void ath11k_mgmt_rx_event(struct ath11k_base *ab, struct sk_buff *skb)
 	    rx_ev.chan_freq <= ATH11K_MAX_6G_FREQ) {
 		status->band = NL80211_BAND_6GHZ;
 		status->freq = rx_ev.chan_freq;
-	} else if (rx_ev.channel >= 1 && rx_ev.channel <= 14) {
+	} else if (rx_ev.channel >= ATH11K_MIN_2G_CHAN &&
+		   rx_ev.channel <= ATH11K_MAX_2G_CHAN) {
 		status->band = NL80211_BAND_2GHZ;
-	} else if (rx_ev.channel >= 36 && rx_ev.channel <= ATH11K_MAX_5G_CHAN) {
+	} else if (rx_ev.channel >= ATH11K_MIN_5G_CHAN &&
+		   rx_ev.channel <= ATH11K_MAX_5G_CHAN) {
 		status->band = NL80211_BAND_5GHZ;
 	} else {
 		/* Shouldn't happen unless list of advertised channels to
-- 
2.25.1


