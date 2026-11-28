Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BC4606A33C
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vnSlXwC1;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lYF32fCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=; b=vnSlXwC1UZriHz
	LSn2ThQIZrXCu+VXgX66oYLxH2EnmC7JYOghhkdth/EhE1OtS9NJjd/o37bYVuKHMstCwA9j03+kV
	qzMn719g/y5zNz/++ImZ/0ddB2Cvcj4zRUWvdVzFTKNZQ+bY+ne8fCQ00krhCT3bvdHYMZ4uBUJSd
	g8DNoxYxtIU/TQV+ixyPWmxIIkF4L6rmgn5ASmkhIqkYkF6x1GeYnIM+kAbtlgn1uw4vaKz/iRQWt
	rw6wIg2didy5kiRImV5tFWrLYhHYhpTi3OL7BR/j2aderjCBZ64lTF+I868I9rhJPlLzwu/DvUCCV
	Gd7hihpOljUnkgz4YYEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2O-00000001KWY-2U0a;
	Sat, 28 Nov 2026 23:41:00 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS2K-00000001KNL-3uTP
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:59 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c4395d31228so1583594566b.1
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909255; x=1796514055; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=;
        b=lYF32fCRQwT5tDVZexz5K/1vLPuRVdZuv+/PDmOLdNRyHFWZPfLdQT0pjoNKSWsa9F
         5udfnmr01kmXoMz2+ns7NuHr+kEDi8g+g8k//KRFPsCJQIOKPHLtFgRIUEz1PzJ547HH
         FlXvA0AXhCLR2Z2bajOt58SYxOoekSrkhOwVz9Tj1rOq0RxRUviDYpR1E8Nib6waq3CU
         ze3KCDxmOI2HbhTh5G9QOF/M1cJPFgOPEySJh3TKTsXbooqJhjvxJKZp8GaQW9A4GfX0
         8JlFHlEle9qT0broACsA2oIn1dGzvvNYwO2oCbkkKhnaqwDW48V3V/skH1bV9lgWeUJn
         WsRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909255; x=1796514055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=;
        b=p3jThq8K6eSKqGAZeQL0hC4e+hLhMSqymbrbXto9m7Cf5VDcPOErmZVtGyBtZf4R7q
         nItEp9i8Q/UegY/mjJ/DXxDgYftCUMFFIQWgcYkKc5nwwVxmoE19imU9sKtb73hFAIk4
         mvrE1XaA3m5EaOjceBaIpTe8U+NzqlOJKCRZ7cbC7T4w+77RiorjxEBrnPSsyuwSe3qJ
         uvFZ8Cw5kY1q0vktnTvYoJ0qkJkXf5YQvHIfupZ9aCMCWhUSwWIbZvZPcYV5doY8JhsA
         iEONY3AXYJ7UvY8tgZ2vJ5nssmTIxdJClYHlddE+qyYt2H6QDBCqUx1VcymFov7EKQdW
         lo3w==
X-Forwarded-Encrypted: i=1; AL+hErET1i6JLL+ulq2uZ5LbFpJQoZha37f45qeJt1xZguFWPszBF3J6loFbdeM84qZYYRuGD4xDLi4=@lists.infradead.org
X-Gm-Message-State: APuU4Z+m6i1VSwOrGsAQ4l8XVbjkorxl6QY/MIY9Qwk2caXlGet1QneV
	8K56aqydDH+L8C5u0oAT3xYAC2sx5PZJvxyMY6p3wdlEKGsGA4Jm/MAWlNT/Hmu2ow==
X-Gm-Gg: AZFdTZdaSSTnPDsVsvDcnX6wpg4IyLIVjLwivHvdIPpuPV4T5HdQ2fLSchWW9NXZzYj
	3U9gzrAh4jhHzkDxn0w6OcjATvMh8mstaB6iUHWPxKpLUL10x80rlXpBPmHP4g9k0wlE1hMS5VQ
	brvDov12F1wPPjcvPATuOmKsUC+sXaRYQEO608In2t11Fz6tr3aQZxLvT+PEqL6OsXngR3x4Ve2
	v4lSpYV/qDwBybNTCXMPGKiKh0IPKf8d8OI4urt1cBw15t60NQvBMZ7VRQmNzZvuNcxiknvSwXP
	zNP9a0IKRAcP7ch4rBtadfpkHgATYQDrAynQkizsR4P7vkY2IpJHBK7L5i0Ab6s+bCz3CleVK3r
	ZTOdkHZ4w/Nv7glRMUPzp6c4l8DxmR2QUHy9UGb65imsm6wlzvKtIO2jt9Cv2d2KZNaIsa061Qw
	CrS4qhlJ0t49amUbK6FBJKeMZKgYa8eh+p2E8vP/ohHpuy/p22yD43aBlcGO9CrIZlbWk1Q2rTG
	VkPPr35dnteuY7+NtU6wOzcZJ3aOC+/Jrt15aEfk7COIc2dCpSLrGl6fBW2Y3J2SxrQFD0f8GK4
	FvT0bt6UJTqvQXJ83kSgDhU3kajrrig5x63f2Lzt0lldIjCra4HC1NaqHPCZZSkmMeVDSHT/gpd
	BHwdw1b37moDVBb0YsKsvbxd8hOW00ze4nQ38WwQlaPB70/xtwfwLS0QjPe470Y3ItP23guBIvR
	4KXCqQ0yVPOrXbn0255JN6UmkP111EknHIsYublDwnOjag6bng0UfBPIGl3DIbx3ttmBn+gSsCm
	+ieYcS57dNtnxXKZf4XxH8gfzQxDtbx6RHabrWSYHRbpw2QZAJxF4qGcW9Smdh75QWGrBPR3u/r
	r+GV9dqOiYGErw==
X-Received: by 2002:a17:907:a88f:b0:c46:d493:501a with SMTP id a640c23a62f3a-c513a8410d9mr2481146966b.22.1795909255000;
        Sat, 28 Nov 2026 15:40:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:53 -0800 (PST)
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
Subject: [PATCH ath-next v7 10/10] wifi: ath11k: budget the tx completion handler
Date: Sun, 29 Nov 2026 00:40:39 +0100
Message-ID: <20261128234039.2255455-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154057_015993_03E0136F 
X-CRM114-Status: GOOD (  12.55  )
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

ath11k_dp_tx_completion_handler() reaps the whole release ring, and
ath11k_dp_service_srng() charges none of it against the NAPI budget,
unlike the receive handlers. Since the handler now ends in a scheduling
round, a full ring gets one round for all of it. Reap at most the budget
per poll and return the count, so a round runs once per budget of
completions; NAPI polls again at once for the rest.

BE aql_txq_limit 500/1000 us, three interleaved runs per arm: both arms
reach 94.4 to 94.8 Mbit/s, and the sender retransmits 4, 6 and 8
segments with this patch against 8, 644 and 296 without.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/dp.c    | 10 ++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.c | 11 +++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h |  3 ++-
 3 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index 615384a4bb75e..833feb981cfc0 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -783,8 +783,14 @@ int ath11k_dp_service_srng(struct ath11k_base *ab,
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		if (BIT(ab->hw_params.hal_params->tcl2wbm_rbm_map[i].wbm_ring_num) &
-		    ab->hw_params.ring_mask->tx[grp_id])
-			ath11k_dp_tx_completion_handler(ab, i);
+		    ab->hw_params.ring_mask->tx[grp_id]) {
+			work_done =
+				ath11k_dp_tx_completion_handler(ab, i, budget);
+			budget -= work_done;
+			tot_work_done += work_done;
+			if (budget <= 0)
+				goto done;
+		}
 	}
 
 	if (ab->hw_params.ring_mask->rx_err[grp_id]) {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index e193aea6cf6f1..fc3e3cb8f8b29 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -846,7 +846,8 @@ static inline void ath11k_dp_tx_status_parse(struct ath11k_base *ab,
 		ts->rate_stats = 0;
 }
 
-void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
+int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
+				    int budget)
 {
 	struct ath11k *ar;
 	struct ath11k_dp *dp = &ab->dp;
@@ -856,6 +857,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct hal_tx_status ts = {};
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	unsigned long push = 0;
+	int done = 0;
 	u32 *desc;
 	u32 msdu_id;
 	u8 mac_id, i;
@@ -884,10 +886,13 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 	spin_unlock_bh(&status_ring->lock);
 
-	while (ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail) != tx_ring->tx_status_head) {
+	while (done < budget &&
+	       ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail) !=
+	       tx_ring->tx_status_head) {
 		struct hal_wbm_release_ring *tx_status;
 		u32 desc_id;
 
+		done++;
 		tx_ring->tx_status_tail =
 			ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail);
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
@@ -945,6 +950,8 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	for_each_set_bit(i, &push, ab->num_radios * IEEE80211_NUM_ACS)
 		ath11k_mac_tx_push_pending(ab->pdevs[i / IEEE80211_NUM_ACS].ar,
 					   i % IEEE80211_NUM_ACS);
+
+	return done;
 }
 
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 54c6f7363dcec..9d2cb2a2a1e16 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,7 +22,8 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring);
-void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
+int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
+				    int budget);
 void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
 void ath11k_dp_tx_drop(struct ath11k *ar, struct ieee80211_sta *sta,
 		       struct sk_buff *msdu);
-- 
2.53.0


