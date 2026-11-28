Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F4160A2601
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jgKdYdYg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=T9zYvmhy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=; b=jgKdYdYgECRIbx
	jieuEQ+K7y2PcUiMFcrhne/UnaeDx6OyN/FPuZguYgLk/8c/45bLaQPoA1aPq97k1tfMxocoNh0kZ
	fpbI/72LORqIfCJTbnM7P/Dm4KrFr6+Bqq9L7QLvWo9EqDeQJHxGQRgAjgUmZWguTo9hGkBnfiFDK
	Cr2jx3Z9pgsY6NOGyWDR09/UIaJl1cAlHJmcx8/j3HzKRegM6DQAn2rg+iBz2ngf74UIT3ER3rJVX
	kC/veTtFZEX04fyhVBjc7DrNTdLac3PaNLP3/0y1p98aCC6D7If/jtMfFTtawv46tQ1HLb1llBpvv
	bvfVqmYWN6N5ASDU1iBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2K-00000001KOn-35AI;
	Sat, 28 Nov 2026 23:40:56 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2H-00000001KH1-0PhL
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:54 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c515369b627so1011662466b.1
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909251; x=1796514051; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=;
        b=T9zYvmhyvjw/pY+8tJmGwuM1MiX/PhuqGDSaUItiMAo5OGKg3HuXcCw1yZxVL7mvBF
         GTEhYEX8M8d2o6Lj1cxg0g0vofYey32kz3qaeTjBLhclwpsIqk5mK0X9kJlogNKcfW6R
         mykRMCBTmeLsLZQiFHq+ccurOwyb1Yj7+1b7p+i/bohNjyOmJV/DB+4O6hzFxpE8JcEk
         Y2jZHfnrP0AIlgbvRGHS7c3WzZEyrYNh+TFlNybyreR93IyhTl6HKW4P64PV31N/atpU
         13pJpAsLYz+AoB7WH/2gLaMo2XPXIODoVpxhoaDEc+xPXtgvqbt2zoPRfIVKBQvuZeXZ
         laUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909251; x=1796514051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=;
        b=hx7NMR6xFpksqBUgJ1Ee0klkPh33wZfR2DFiVOlf1FkUx/M3M2oHw5FuU970fGVmAZ
         IoUD//slrVAtwxPvV9BgeHhjIRy0RdE/qkwdUgyS7MDOO9hc4kE8dYQEEHLHmZliODzN
         5OyIf33wG8eYCofeX/tyl8cvEH8/60DYHf7RNHig4M6Rs68bqBOHHHF/AXZT7LgbWSBP
         iX2MsPA6JWHEEDwOE5+5MlfPokBsY98ZJrwkpUvr8fed0yU0SythkSHLDCY30jHuUGE8
         Gq/mTL2/jHyB9tLXZJzgg2zNWFKTvtvFlTD43opgf8NIid+gQ32RJh18lIZpEfwDiDKR
         PbdQ==
X-Forwarded-Encrypted: i=1; AL+hErHDgmXlauiUfbLKn4b93Ex8SCqdkWMZsB76EjxfjOHY/X6ULYsyZLoqO23uKUkD2eLCxcJQOo0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+kNCkoON1fKS4mpusW9sD9xl6FV1sGyIt4bZ3zfKhh9tZE/MPb
	OM3IUGga/zrnGKxfu+F10ONogKSj1B1MYXCFtgefsESvXouRTE/RJyIsE10BgxYwSw==
X-Gm-Gg: AZFdTZdr6BA7+S+x2wQmN8reEz/Rt38UxqaIoGMqxTpBIyywucXhEaawv0NzeG8Hz0N
	vpp28J3FLgaxVk0gSNbCSISFPvd9qoQ8glgXhU+ii/LmaCuTmPSLhxiJTLCO0R4QVOMB5HZzBc2
	il3UYIr6qwVmY8gPX+dFvHwiLlYIytOXfAtZ3VNYDcr5BpzCFJ9K+xlGKpB5IY83I5VXGbosJb3
	ljMcDro0c9nOfTmOCyT5KKS7tYxs1yiLSkmoIIe+4NwILfDku7RcF+BRznYztR7jwjiiod7ZwvF
	mufh03QQJ/9VIhTQC6jtgrMmX/rh6kFIgx8IPYhW41AaXCHupqwdK0K/gmnBq8qcXLM0Sk/icKB
	h2HKC4D9vkgN4YaBVOlVPKFcW3l7xv8ybKJLr2DXy/0CeK4LNwvkjsbny8299V0dsAn48+EzJVX
	3by+LuesWJWGM29C+3VNPNYUWeKO14CzzI7gIV9HRLu0yHVoOuay8dUUsztffrA50CYQqlRb7dZ
	ccslkuWkwuumIRMmJEWGWObbtxjzxYDrKlOGQvHIabRkdXN7wlOvQrMiC+4uaIFKbHYY52l14wk
	pNmsiBIg4dGDFSBFyBuoytT68UWjiUkPx6teBjgXM4tW54Mpz0dlz1GFWd2qYb6ykUPbRLXdFF6
	AP22nS0jARHVZE3/TXYpV57iC25OGzSPZ68JBzh8BRIi3f/iHKOdble9yUB9euIZprPop/gXZ7W
	NfrDQBmZltsfZOeTlaHplhIoBkRwXAv9MxzewJ9/f1P4Crpe61TXSZg8TyEjsRsx/vXgVp7LjL4
	KRFSQcluTPfPGbZnce80bN90doqq2Y8Vk0M9MBLHNAEUp2vZX/yVbWCQksEO61FWGoWbJgFh1kX
	UBo9fkqvcFDXNA==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2153000266b.9.1795909251149;
        Sat, 28 Nov 2026 15:40:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:50 -0800 (PST)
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
Subject: [PATCH ath-next v7 08/10] wifi: ath11k: charge received airtime to the station deficit
Date: Sun, 29 Nov 2026 00:40:37 +0100
Message-ID: <20261128234039.2255455-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154053_177015_B7F44A15 
X-CRM114-Status: GOOD (  11.89  )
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

mac80211 charges received airtime to the same deficit, as AIRTIME_USE_RX
is set by default, but ath11k reports none. Register each received
PPDU's duration, which ath11k already adds to rx_duration, once against
the PPDU's first TID, or BE when it names none. The TID comes from the
PPDU end user stats TLV, which is added to the default monitor status
filter. The call runs under ab->base_lock, as on the transmit side:
ath11k_mac_op_sta_state() drops the station from its peer under that
lock, and mac80211 frees it after that without an RCU grace period.

A station uploading with DSCP CS5 moved its VI deficit in 3 of 3 runs;
uploads marked BE left it unchanged in 3 of 3.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: register rx airtime under ab->base_lock

 drivers/net/wireless/ath/ath11k/dp_rx.c | 11 +++++++++++
 drivers/net/wireless/ath/ath11k/mac.c   |  1 +
 2 files changed, 12 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 777c56e416aed..1e4080caaa80d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -5280,6 +5280,7 @@ int ath11k_dp_rx_process_mon_status(struct ath11k_base *ab, int mac_id,
 	struct ath11k_peer *peer;
 	struct ath11k_sta *arsta;
 	int num_buffs_reaped = 0;
+	u8 tid;
 	u32 rx_buf_sz;
 	u16 log_type;
 	struct ath11k_mon_data *pmon = (struct ath11k_mon_data *)&ar->dp.mon_data;
@@ -5347,6 +5348,16 @@ int ath11k_dp_rx_process_mon_status(struct ath11k_base *ab, int mac_id,
 		arsta = ath11k_sta_to_arsta(peer->sta);
 		ath11k_dp_rx_update_peer_stats(arsta, ppdu_info);
 
+		/* Charged once per PPDU with the measured duration, as on
+		 * the transmit side, to the first TID of the PPDU; BE when
+		 * it names none. mac80211 frees the station without a grace
+		 * period after the peer drops it under base_lock.
+		 */
+		tid = ppdu_info->tid < IEEE80211_NUM_TIDS ? ppdu_info->tid : 0;
+		if (ppdu_info->rx_duration)
+			ieee80211_sta_register_airtime(peer->sta, tid, 0,
+						       ppdu_info->rx_duration);
+
 		if (ath11k_debugfs_is_pktlog_peer_valid(ar, peer->addr))
 			trace_ath11k_htt_rxdesc(ar, skb->data, log_type, rx_buf_sz);
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 5312f0d8faf34..461f06336bea7 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -229,6 +229,7 @@ ath11k_phymodes[NUM_NL80211_BANDS][ATH11K_CHAN_WIDTH_NUM] = {
 const struct htt_rx_ring_tlv_filter ath11k_mac_mon_status_filter_default = {
 	.rx_filter = HTT_RX_FILTER_TLV_FLAGS_MPDU_START |
 		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END |
+		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS |
 		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END_STATUS_DONE,
 	.pkt_filter_flags0 = HTT_RX_FP_MGMT_FILTER_FLAGS0,
 	.pkt_filter_flags1 = HTT_RX_FP_MGMT_FILTER_FLAGS1,
-- 
2.53.0


