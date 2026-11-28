Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B52A60A3803
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2QCDfKGu;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HnYewsGy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=; b=2QCDfKGuw9jV4/
	88Cjehpx3fGlwU/LG6KrL5Ob1jwQjDTXQMFX2uh2f8TAGEVCCt4cotmDWGp4zRKbjaUg8c1Vi+5yI
	30DvGziQrrPmMKWUrUn541+DIYE4EfxXtQYnyvtG6jp0ypRBMTidTFGRiHHS5CiImKbvniGVkdXYh
	q8tY6AwMT5mxwJNXDZ2bnVQx6nu+YUaC/pSPPNIKaHCzmiQN2r54HJffoUfaVoUdVf+c9zrrs/pzQ
	21b+koEyURr1BmYB9Jcq5J4nsMaO6Ipu9VXPL86fGClsTqqpdgK3sGWNerXsax/ufVBZOySzNC7a1
	yY9e4oRrh1f5UsravWmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2E-00000001KEG-1G47;
	Sat, 28 Nov 2026 23:40:50 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2B-00000001KAD-2hBB
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:49 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c516a194350so456214966b.3
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909246; x=1796514046; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=;
        b=HnYewsGye8dcvrLJj1iF+ZuM4eZ92TmTBqFnyR7LN1kI3hQW060Px85UUuNqSAtZYg
         bcJ12AQDd3m/Pl3+dHmPpmNbBOEDXP0JZPCxDjBx7A9Y7bNF1wIb6sVP5M9YFeVZLU5N
         Zu4WtHr+5Lu4L9/OE2EwXoFAQrDTWT6yuD1U/dUo/Ji9UrttUsd3LtMvLQn2h8V9KXLx
         eOW0Zv6iqQpISB9Eg6AgtfNouCwadG1z5VI4XfFV8zq4a5nR5RgES/5SiR+obHDPDU9b
         qGMcZ9vXfp9IenbkNpKGY++CzU2Y1QYFxUPHhudW5t48Oka7H2w8xOdmjhj/2dVewpwe
         wz6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909246; x=1796514046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=;
        b=t+aNnTp3vW4cFsmxLtJcF27Bcz0g+dRJnAVs8kXWAvHpRx97KrVG64nY15SA6vRoJl
         ToInu0shpLMg7FH/F1aGGI4S3dtittxdJjMIlUqJN7ubZZj4MVy14G7zbHYmnw31EjcF
         e11iEw7o/f+LMt3ir70LKOdryLZIaYIJoCjoGDOURNeSkeZ4j6UFQYCYTWUGhCAzXAah
         YjY51kvABereokNVAUK0yLAcjYZxQQxus3Jz+VxnJUgHTj0FEoAytqsF0rKLQuLIWnkv
         FyHcmNPsd5ANK3Ib/V59R7gcqvTGTjPn7UgGoltqpmSjLeBe7IqRGRLZLB8jolP/vRVb
         pQPA==
X-Forwarded-Encrypted: i=1; AL+hErF1VZn4He8lc94CK5oqkQjI2LJNvu2j58jUqgDY2fVsQ3NT7c2LLORTzJpDSMfqcuXnu0gwphM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8eb5w5EuROk0Hgfu5x8OQKVGiWJJW0Ygn5aQ+tCCAUYRaBTxZJ
	tvI0LUHwJ3Fj55rbLarsQfEMOFyqmgjm4I4NVHSxdGYPukZBjXfLEPK37MdCxIiOQA==
X-Gm-Gg: AZFdTZeMfq+gmtGB9I+D3o/u+prBnZkIAQcknVdSj8rIoniemCb2MV2eBj4U7rnJGQM
	0ABEFC69pMyQ6cS9Jk6DvOQQcIlxPiUX7/6J1oAUpzSMvA19q6qKE/isWwGdOYw9D2531I0IkMs
	2FR0pQnCbYnoxt/M2iULWZ+AXV9oiNP1kIjF2cgP6hyheRymdYrk5a2XEt6Lu+GSjhIri9zbUj2
	E7dBgmXNlmVcPGvnLHg7du0OkXI9npRhWS7mvgXdlBVkfCNKWk1l/k6NzuHUq6blsftqVhbiXqM
	DotPbpkDkb3QRzhETHCH218Omxd3DqWyJ9sWw08UexxcZ3Al2DwQZGsm7C/igFRbk64roTsqwy5
	xpInFeA/kTQk0QWUQZA3sv7Ee8naLudAcDzzIgrTjsPfS9pmTvaZAUPh87jTkFH8zeomymLzAZw
	b0ed3dMIS8blGyXSzMWBr16EfIRZ0n6/eF4h7+S6cODgtsPtnv0sM+jQCOb247haPy+SjTsXjlE
	HFjybfeQMCg2l/ViQk9d73B9swD5qKYpvpkwrJqmOpP4zaGdh3ueYzXeZJDKA0gaBnrdWio/Z4F
	MxJDb/oqicq04ODBhvdMwPGle2UKDbq+BGev1Fpo6gwkrH21GvqiByQNPUkIHHea9JHJ/6rdzs2
	O5unJaByARN3cKjBqvBtjBl+skcygQVcuc+5HC/+hQcTtJIEesqIQwb4+jrHBpsbmuVOgedBxny
	tkftSxB8g1nfC1cRB/9BdkgogSjbdoedQaduP2BkFt7xjlaNxg3bF7gsUbUfqa2Ho3E1t3+Hc1C
	LKMVX3SAqRxhimi0wIioOqQcG7uKeFZ15M6UyG3qKqB62Zodaq0Nb/9y1EkvG0e7qDq3CJ0XmTu
	b7A8NYYyU0zrEg==
X-Received: by 2002:a17:907:5020:b0:c2a:b1cc:158d with SMTP id a640c23a62f3a-c513a89f470mr1514743866b.32.1795909245714;
        Sat, 28 Nov 2026 15:40:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 05/10] wifi: ath11k: report tx airtime and enable airtime fairness
Date: Sun, 29 Nov 2026 00:40:34 +0100
Message-ID: <20261128234039.2255455-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154047_707834_E222F2D5 
X-CRM114-Status: GOOD (  13.93  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 charges the airtime deficit only through
ieee80211_sta_register_airtime(), which ath11k never calls, so with
NL80211_EXT_FEATURE_AIRTIME_FAIRNESS alone every station stays in
credit. Register fes_duration_us from the PPDU stats, which ath11k
already adds to arsta->tx_duration, and set the bit. The TID comes from
the ack/BA status TLV, sent only for a PPDU that drew a response, then
from the completion or rate TLV, then BE. fes_duration_us is the
duration of the whole PPDU, from the common TLV that all its users
share, so each user of a downlink OFDMA or MU-MIMO PPDU is charged the
duration divided by num_users, in arsta->tx_duration as well. mac80211
takes only local->active_txq_lock[ac] inside the call, which runs under
ar->data_lock and ab->base_lock.

'iw station set <mac> airtime_weight' fails with -EOPNOTSUPP before this
patch and succeeds after it.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: charge each user of a downlink OFDMA or MU-MIMO PPDU the PPDU
duration divided by num_users; reported by Christopher Griffin

 drivers/net/wireless/ath/ath11k/dp_rx.c | 23 ++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/mac.c   |  2 ++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..777c56e416aed 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1382,6 +1382,7 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	u16 rate = 0, succ_pkts = 0;
 	u32 tx_duration = 0;
 	u8 tid = HTT_PPDU_STATS_NON_QOS_TID;
+	u8 airtime_tid;
 	bool is_ampdu = false;
 
 	if (!(usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_RATE)))
@@ -1400,8 +1401,12 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 				usr_stats->ack_ba.info);
 	}
 
+	/* fes_duration_us is in the common TLV, one value for the whole PPDU
+	 * that every user's stats repeat; a user holds its share of it.
+	 */
 	if (common->fes_duration_us)
-		tx_duration = common->fes_duration_us;
+		tx_duration = common->fes_duration_us /
+			      max_t(u8, common->num_users, 1);
 
 	user_rate = &usr_stats->rate;
 	flags = HTT_USR_RATE_PREAMBLE(user_rate->rate_flags);
@@ -1490,6 +1495,22 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 
 	arsta->txrate.bw = ath11k_mac_bw_to_mac80211_bw(bw);
 	arsta->tx_duration += tx_duration;
+
+	/* The ack/BA status TLV names the TID only for a PPDU that drew a
+	 * response; fall back to the completion and rate TLVs, then to BE.
+	 */
+	airtime_tid = tid;
+	if (airtime_tid >= IEEE80211_NUM_TIDS &&
+	    usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_COMMON))
+		airtime_tid = usr_stats->cmpltn_cmn.tid_num;
+	if (airtime_tid >= IEEE80211_NUM_TIDS)
+		airtime_tid = user_rate->tid_num;
+	if (airtime_tid >= IEEE80211_NUM_TIDS)
+		airtime_tid = 0;
+
+	if (tx_duration)
+		ieee80211_sta_register_airtime(sta, airtime_tid, tx_duration, 0);
+
 	memcpy(&arsta->last_txrate, &arsta->txrate, sizeof(struct rate_info));
 
 	/* PPDU stats reported for mgmt packet doesn't have valid tx bytes.
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index bf39005fb0ae4..244e2a5b27b1d 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10656,6 +10656,8 @@ static int __ath11k_mac_register(struct ath11k *ar)
 
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_AQL);
+	wiphy_ext_feature_set(ar->hw->wiphy,
+			      NL80211_EXT_FEATURE_AIRTIME_FAIRNESS);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_STA_TX_PWR);
 	if (test_bit(WMI_TLV_SERVICE_BSS_COLOR_OFFLOAD,
 		     ar->ab->wmi_ab.svc_map)) {
-- 
2.53.0


