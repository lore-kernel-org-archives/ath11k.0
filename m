Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E02E606A6A3
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 07:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B3yYUsme;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRmmTGPW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJMwPhyo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=; b=B3yYUsmeYdU5HG
	CqutXeKgSfzwR2Jai9uY6R4Rtgg0UP3ge+1P7wXenltLyKyzl31KFw9zAKM1zVN8if34c2QoA1FUX
	jkPBuMt1jC3AJNPD724mdyViTVHN6xqNYnNYgoXwSXPwjmr08II9XBpSYxqKBFe1OSfXfcmEjh0If
	aI2thLBjo0Uacmx3MLHUlioopj+xSB4BU10r5JsovoCXWs6qXptYOZnrjv0v/wXdCXTmUxrfldwNy
	7jkmn1KReKDxdmcNIqH1E3mqa4CblVrGy98P2KR+b9661+HoSf4HnZOs86p+bbRGc7miQ14ISD13z
	QG4DLoiuY4EWXaEsAi+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGOA-0000000Cf6r-34AP;
	Wed, 23 Dec 2026 07:03:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGO8-0000000Cf5F-1kJl
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 07:03:53 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Okg4190703
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JvvtDomAhsu
	rHOc0a8Flkg83MsZgVlsi/CknwT9r18s=; b=nRmmTGPWiUD8+kOFAkFiJWjID37
	rTfiiCNV4eeXsPo2Zb42PHK87ErY77J7gA+iUjmwjh8550e1nz6yT9bmEcqMMu1t
	9YbMslVicHIjmxKob2YD7RWBl6kTb/EvhwCrYkJ4izqOYLBOwDVO7UlgOM4abm7y
	hSAPQH5osr3ZsY2zk8jbsg9oKi8/0LHtoaURxh4mD+f23J/Lg7eITjZHWsx9sTlZ
	jV5ROPMl6PphkiZbgP2H8M23X3XrnaHRtDq5wB4QdztT9QXi7YZYdldzlkkJmcpF
	4HHsYJO6U6aQJYpieZ9pSAAWP8b0La8FG08yvTz0lml2xm9zA2ccrDy9jKg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53j1kp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 07:03:51 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so1205591a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 23:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009431; x=1798614231; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=dJMwPhyoAdKFY9eQjll8duZatvAjvQzQr4sW+wvfzvOKMBukIVm83dx7NBwoLtgjYF
         nYcLWvQ5jiOmMJc8TUaZ2iOyBoHNjGW4NOvu5OPOOGoT+220cDweVwd/VCdl2Z+EHayV
         xsOiNz//Ho/TH7xdArelhBCMdB3Rfcuq9pDoAfqIAq+VNXr8fmLiY4t+pq9jBYLPjII0
         iTDSwpx1Kh/KDVFVadbUQ4P+SUknFBS50hCBDf2SEmVhxT2l1Ogl7dZ9ekRu3JYB0hEs
         yKKODbIvfhUNdxAzeTzHYul8C4ZHWUKpCVJHoMGo7cIya2Z323TbLt2ioKWJaIfRu/mF
         tvXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009431; x=1798614231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=yFT+09YDjYKl8LZAs/u5N5KhtjINyt3YQMJeCJp5YV9ovpIhzdmyTIaAA7TWHlEjlc
         vjdF02ZvSD+rowgO7CRlnLPx98Yw1gz3DLjBluI17g1amfOjA8mAjHv1zOcrb2p80zSY
         w9YSrn7R4+xnZHAnWKlGhcMoRdgc1LHuXGUey1NwbawTva7FSC2jGZsfN7ny6c4LsnDn
         9q6hRM6tc415c9J+WsHiImpHc11bON+3dxiSEtyoFoHXtk/EYcukyrhoPnxYFBwBLJA+
         6R9ekUiGZtcI3SJCpL/rwcuAickFyuYrlz4gWkU3s3gRx7JQGYNMSGFcCG6gebc6Gxct
         EOEA==
X-Forwarded-Encrypted: i=1; AL+hErHZMGMwff0a+j4fooEn4jXa9fZjqr7QWZgKBj7yWfFjeqtvP7v/1uFweG+47psIWFXuIqqzwME=@lists.infradead.org
X-Gm-Message-State: AB4q+uFfEkn0gxvkt9dV+9CzKIAHlpzYfFmsYpVwHp2/sLIWaPuJmhd+
	OldkAKZYEdU72y0dj5jdrPaN9gUaI/pMJTtSoEH33BqMIBkqz0UKYQToljtu2s0P0sS6o76PKKU
	tetSJ6zgnai4VAQ1PcyGSZDFrLcokPrGw2PqTQXy3Ft2uPyBI4Qe4Cv8Sgz9WtxNF
X-Gm-Gg: AZFdTZdkqKj82fDbJb3BbMrcuHb5i6cDjKWe1UJcd13u+FBoT2gN2E/Udh5gc1cJTSB
	rIBxMrHM/Kk4jvf5DXQ4TRwibkwgtP7Y+3w0xd4EnpBJwbLjgrzTrLjWH0K8a9WtUn2oto/WEuU
	zsCRJq7X7jU1CHBirrAPubdsBievIEZk+x/KiM6eKJ8ym10mE2eqow0gHhObq656ph9ZsmEVDsO
	TemLFiTNH9a2nTccKKxDbVh1FnB3qPE4FLk7HcL2SXReOLCRaZEYAPXg9cCfnabN9g+SOBL6DmD
	jHRAulAP8qz2n9pUVRZwXV6a3gwUsXPc6lk43yr1UuvIWoY0sOsK3xQHKJukLyVXXZh6GgfldfZ
	iE5bpqCu4uK07kYDfctok+z16AANXRpZcfdzqN1dhFsDmlHqliWX/B65+JEPL9hpalKeR2GlrDu
	pnQJUfAun6z5tPCoSkxba4qySt56LFbb7U+XvB9mAC/+hsrtE=
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr41022605ad.3.1798009431149;
        Tue, 22 Dec 2026 23:03:51 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr41022315ad.3.1798009430550;
        Tue, 22 Dec 2026 23:03:50 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:50 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/7] wifi: ath11k: factor RX frequency parsing and fix 6 GHz fallback
Date: Wed, 23 Dec 2026 15:03:35 +0800
Message-Id: <20261223070339.2177493-4-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX9KtcXhevaq3X
 h/emCX8XjnMKeRXWgEm6A4Hlp5FQgkTKOUU8CvZDOaN15T65Dvgbb7MWcEgBL+/06lXbjxHmgu3
 tm8K9WfY6YFPH/Srr8PZEgLdwEpV6x3r7oRgKLmUk2jvTx704rNlVlciqOMLH+QOvGHBml7O7Je
 GGpojGkwxfs19Ck16+aAV6r/Yg54SE5iuM4FWbXj7VI/v14ovbgi3/ENgTYvrIpmVhxotwtydqh
 9yMl8s/C9g/RB8dCCo1YYyoP60dnE7E6eZaN1ntGugMifhngmOxRe2R20HpWLGslFWTC0sxh/+N
 Ej6fOa5z/W3K7PDcxkXglKpqK42qvkixjpzUQwRMe4CDepgUDFC627e9iwkjq51Q4cIvPkkr4GD
 pGECm86Uum9ZnUF7CCj7kmcoEv7Gkvxg5CHYdWM3xXvJbhaVeYauIN7hp+Rg/vRnUocJBKsdvye
 kI4a5BzvPe8QfT89vXw==
X-Proofpoint-GUID: 51SBMchTxUedL4OdHybHt3Y1e1-OLcMw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX9+Ml5EMJpocA
 sbBVg7mMh+UBrpOHLnu9GyS8MDoHuEC5sGYzKE6CFmmP4GO0w2mASM+yZM22kOBatWDr/9jTsTY
 D/gQk8jtfifptMZIcMbvyj9Q6vXEKcw=
X-Proofpoint-ORIG-GUID: 51SBMchTxUedL4OdHybHt3Y1e1-OLcMw
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b7258 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=cZSO7cj5C3EPjGK9pdQA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_230352_463506_80AF89F5 
X-CRM114-Status: GOOD (  16.15  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


