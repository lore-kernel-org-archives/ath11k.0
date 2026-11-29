Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55F1606A33D
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 00:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YzO9eabS;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VQZf0zpx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=; b=YzO9eabSHBOwS3
	rCsH8krg0LaT7jHNFMXbKU30K52mZyt3gRCQO1197ASmCVsfnjOBeDD8/asmPAxnS4zu+Wn8qB+is
	RUKZ0jiUg9AxEFXAxdBdtwtV4VvTmufpjBxZ925EZxOCHd1wi3Z3vzbW+Ear/yUCdNcBXTwoqT0SN
	/C3Kg0suDC9StHPM5xPAKAVyFslqcBcy6G8SPy1vL0VoQ5Hi2RelpthcML4ZKkYpla9h+jyGcXig6
	17hTW2PcTvCp4qzeF4/RWPp+l3QXPKByfxRO3gqZKgtxGZ4jfwwqscJNkL6j0VeGq89d0obND1JLR
	Ka0dPEXwHlSgIjUHRC4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSoW-00000001NCm-2WEd;
	Sun, 29 Nov 2026 00:30:44 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSoT-00000001N87-0UHD
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 00:30:42 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so10892533a12.1
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 16:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912239; x=1796517039; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=;
        b=VQZf0zpxetfmixFliVm9eTPBUQPlHNa3uZvXOc45eQZzh0GPhGYSTClcAU8vJhcoCm
         XPE06YCbkWLKT1maoNaj1qxUdDhjj81d/RLm7TWPGdgyMw+530o5njzmUHSg8fTL8B1m
         FhNxsJA3117Q/R760tovDXlqOPQUl8FY8VSgs6Gq83v4A1O6hoJ5/IPPSV1l0aLgswDX
         LGpX2rRmCA7FqT+Q8Ye6a+ncBfqzFG+HpNpMBxiN5hb4swRTJ4E5P+GuHCMnIvVxpHIa
         wAVuTS9CH918vpxdDUdtK2H6b0guXaOptzEwVZAA8uCqaTMjZ4HeNpPv6CMa694es/9d
         8nLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912239; x=1796517039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CXWg/PTn+w0Yaj3BLRRIgN4Ltnucv/fTM5t3wX4zHSg=;
        b=2q3XHh7xENXE5Nf0rXBNdc+RikukeKlRZuTJd7N9jWM04cvuFr/AKGTJTVU2qLx4oo
         A37eTAliBVXbKJAq5Cr4yQU66eKbuzQZi3f9k02DkrLOwuZ+Vqq8QrXcj05shGiAUSiX
         GrbBfd7qoBQyQspEZ+ZePM7UMtHvh88k9yqll48MP1/wSQvl+e/jNgFO0n7otDiQs321
         iR5FB5IZECIY1H0Hhzr0OEOQgugUfQdE4TrmqUkWOiKihvYX4fj5RVUUbFsxoF4/SiRx
         UKlgblEeYnUcLInHKefR2bvwkQNhavT3TyrifrosZKRZWfxrvQFAJKFukhmz5LhGJ7Ye
         EHYA==
X-Forwarded-Encrypted: i=1; AL+hErE9r18Cb7+mDZZtE5R6SBbDFqHji/BO2VMjN3sY/GezjIG7SH6PQFx0vc1rt38ZVpnIgpAYQdA=@lists.infradead.org
X-Gm-Message-State: APuU4Z/fVBs2ztxGljZ4EMlSeaBIuCYu0ZZkd88eEKSjvEojbezxsxIm
	G+sPDiQF+tk/grWo996fDe26Y882AwiM8WWDeD0hWlni2bmaXw/WvvWMzucwUHl0hg==
X-Gm-Gg: AZFdTZeyteOUbHzv+PZ2lh2APiDcPZHxAlzyrzf6AetZNSlFy3MGmNG7J4aj+OBlRIw
	AjItNd10eayUwq+tWew8ghpwSyMst/ZMe1hufSKgB9bnyggL0WODt9f0F8x8EL8KSKOq7WyrWWX
	AxitzxJ2xhxhMsZ3RigbDqCOO1wDpZQ1odwN+M2yJHF9mOPZRpWlNf8CuyCqXK4PrlZxKqd6mPY
	JgqIn9JwnxucXQFzyswFrNw0qEpfoJrmsfAISAC/WiDwnyYgHw0jTVBexQAIrA4tM1aYG93IGw9
	/MbXKEaGsNGKF5OSfU/8Qd4q2Fag7ovYbrPe06V1MytuLK8yUbb4JVJ3HB3JNyqB+ge8NjPK+Ng
	CYyWsxp4RU4yi8aiHzmUJMUEOx5VEVItORlTvQnM5dodO5nokQ8yGHKKhTvTmKnsgzp65WYln3C
	VyyOeWxydcW8NcS87dYwXyWmrf4A/T/Jgyy6Ny0zvemvD/WQjoS2xJpbQ5tMkQlAb+V/3rimBpZ
	eVDDPzaPzg60WsrxCbwvUbVlgCaYfRMJ+nbGyFBo9i8f8fXDOAFGU4437Q7DD8X0sd/+i5MVViE
	0+YP3wKkqIC+2ClHFr3ywlxYjLprWPTEZUuimTljHsdRWczxDBnn1l28CxJrKrMMayVAo15jOIf
	vR/laM8B3fwfGm21+QgtHyNcOGsy6Ln1wgjIH4kT/zNBbineVKaWApiAmX+98+uKa0aFFJWEbD7
	3wM+JuGe/WzH3ZyinKROG5lkx2b+paUMsAQ7n54cDLvTsjHcQj8RSfJLwZrUd5UI8Oj67Azw+72
	S7aTv2JWuQP3YaX9E8ZnyUFNUK5VaIf/jbgC2BNsFCN9epWUDSqgX5UUQVkhPyljE2YFpBGK9rh
	GnXKASU1plXs
X-Received: by 2002:a05:6402:1953:b0:6ba:ad05:3fec with SMTP id 4fb4d7f45d1cf-6baad054b87mr15615806a12.29.1795912239267;
        Sat, 28 Nov 2026 16:30:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 3/9] wifi: ath11k: push TXQs from BH work
Date: Sun, 29 Nov 2026 01:30:29 +0100
Message-ID: <20261129003035.214349-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_163041_188700_944B5403 
X-CRM114-Status: GOOD (  13.22  )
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

Each frame that the network stack queues from a receive poll wakes its
TXQ on its own, and the wake ran a scheduling round at once, so a round
handed the hardware a single frame and paid for the ring access, the
locks and the scheduler per frame. Record the woken access categories
and run their rounds from BH work, which runs after the poll and takes
every frame it queued in one round.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/core.h |  3 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 24 +++++++++++++++++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index d28e0c043f5ed..078ae8448cf08 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -717,6 +717,9 @@ struct ath11k {
 	spinlock_t txq_lock[IEEE80211_NUM_ACS];
 	/* access categories whose round ended for lack of room */
 	unsigned long txq_starved;
+	/* access categories woken since txq_work last ran */
+	unsigned long txq_woken;
+	struct work_struct txq_work;
 
 	struct list_head arvifs;
 	/* should never be NULL; needed for regular htt rx */
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a908d6afaecc1..cfbd80edeee42 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6794,6 +6794,7 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_work_sync(&ar->channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ar->ab->update_11d_work);
+	cancel_work_sync(&ar->txq_work);
 
 	if (ar->state_11d == ATH11K_11D_PREPARING) {
 		ar->state_11d = ATH11K_11D_IDLE;
@@ -10214,10 +10215,30 @@ static void ath11k_mac_schedule_txq(struct ath11k *ar, u8 ac)
 	spin_unlock_bh(&ar->txq_lock[ac]);
 }
 
+/*
+ * A frame queued from a receive poll wakes its TXQ on its own, so pushing
+ * from the wake would hand the hardware one frame per round. The rounds run
+ * from BH work instead, after the poll, and take every frame it queued.
+ */
+static void ath11k_mac_txq_work(struct work_struct *work)
+{
+	struct ath11k *ar = container_of(work, struct ath11k, txq_work);
+	unsigned long woken = xchg(&ar->txq_woken, 0);
+	u8 ac;
+
+	rcu_read_lock();
+	for_each_set_bit(ac, &woken, IEEE80211_NUM_ACS)
+		ath11k_mac_schedule_txq(ar, ac);
+	rcu_read_unlock();
+}
+
 static void ath11k_mac_op_wake_tx_queue(struct ieee80211_hw *hw,
 					struct ieee80211_txq *txq)
 {
-	ath11k_mac_schedule_txq(hw->priv, txq->ac);
+	struct ath11k *ar = hw->priv;
+
+	set_bit(txq->ac, &ar->txq_woken);
+	queue_work(system_bh_wq, &ar->txq_work);
 }
 
 void ath11k_mac_tx_push_pending(struct ath11k *ar, u8 ac)
@@ -10956,6 +10977,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 
 		for (j = 0; j < IEEE80211_NUM_ACS; j++)
 			spin_lock_init(&ar->txq_lock[j]);
+		INIT_WORK(&ar->txq_work, ath11k_mac_txq_work);
 		INIT_LIST_HEAD(&ar->arvifs);
 		INIT_LIST_HEAD(&ar->ppdu_stats_info);
 		mutex_init(&ar->conf_mutex);
-- 
2.53.0


