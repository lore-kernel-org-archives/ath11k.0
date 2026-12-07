Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93424606A695
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 03:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H2+dJgim;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LBxOn3hM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YhOQYuZBYwzjxzATJLfiIqmOeZeZLXTkZbDVgpjI1nE=; b=H2+dJgim0Aia4X
	wp+dziIO3oZM+USipMCxCqcU7xC8MXdSm2125kmUnZl4wjDotwb44gcrU30PP3kuGFPGSRRSJ/Vd9
	PenOCg0un9CHQJ8k+2/iHtd4W/qNt1IECsSYgTHSmUrOqHxHSz7TCBhpG/hwK1QMMyEu/94QHVJ/k
	LTolpInDCeUK78mH5wSNxfylayJHIeWy12r4/+lOKynLYIHAw75wQBT/NVOsFv3AnRsaCKMyCtkB4
	BGZHoz67o5BPKYpMuoeUzDG6f1IBIrkSCak2qVJrXjKt4luaFVy/I7xG0eiue+NdhD8DpS0twg+KG
	QakSwvpbK1tSOU2irv7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzi-00000004UdA-12DW;
	Mon, 07 Dec 2026 03:02:26 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOzf-00000004UaA-1Nae
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 03:02:24 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so229397066b.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 19:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612542; x=1797217342; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhOQYuZBYwzjxzATJLfiIqmOeZeZLXTkZbDVgpjI1nE=;
        b=LBxOn3hMACM1tMNGHkSDSDr4QcjxWxuj229/UpOGOZ24fDtVlDy1OqEXNEgAzmAXav
         7DZvyKymArOXEX9a87rKMkPiKOSD3zw6S4USVmGTCXLo+BZ0viUIidk58HA8pcqJduQq
         RUPoBF/S+Lq/JaquAea2/EaP+Hc1xlSiTBNDDSCRocgO0wZ+HSkaOk5VqRmayXFDtU+J
         rBHsi9SQeBIsHiyUeQCwl6/LKGzVT2XWYo94emW7IOfbcWFGhAPWClT/6UXuzsxOMSut
         Deez1xOkWEn2OzB9ILYXueqn2QmptF8jfNChrk4Vl2jIEAntMYRrscCsHjwuXT713dbS
         URXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612542; x=1797217342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhOQYuZBYwzjxzATJLfiIqmOeZeZLXTkZbDVgpjI1nE=;
        b=BZZHo2Fczb5BAHmkjQYFvRjq/UVNVpErLRQVYcKUv+g+KbUXaEiuZrutPSuqaHwvgS
         mYuUr/V2PsygactUJNygXLW7ky29RREP9LCTGn5QfjPuEFuh/zLtTclGw42TPto/yYQ5
         sWhn1IUIFiWfi+j304VpZG7YP8zxmtEGJjua0G0FYYW0AMsh2LQjmyjo15wAycdlk9ig
         GdS4YHyM6+H5ua//+cDnhcBD8kPuK6ISV0MjkxT2vH/GZWgc1lSM2rhw/eQRG0jVJDfo
         emmU9E4H9aZzEGOTMlC8Gsl3cwyw1yz+NBKlznTJw870PuXR/Xw0NwxksJWh7AjDEqlb
         gveA==
X-Forwarded-Encrypted: i=1; AL+hErF/ex+wh1jKcyiLZ9LSfIDaCpntozf3pqeQI561EjjJbuo5uIw01YIUwpqtKcYKEtpRS/dbA4Q=@lists.infradead.org
X-Gm-Message-State: APuU4Z9XoMwYepNr4ptTYQ8xalSO20/Biu2AKOgZbfw5wxmE/h26I1aP
	UUsRN2rRah1s1ySStuHgbipaCE8u2DJeDmWybr073JDUPvI+rSVtw0UN5X6iNhfoG+yQqH9HJ3R
	zT7Ouwih1
X-Gm-Gg: AZFdTZeYKDlFUtkHETDNZC04SPJjJJzjwEaFzM58pMVVH5Wp9pnOJ09BECyKrZWZgRW
	80Xtle8cQuzJWgP7XSKq0hm+jXqgGs6aXFmqVswAt9j1wR/uXMs3f6/GPhplyWwfkftYL+CK/Qa
	9VThOWkJxlX552qaOKKLjlq7+T02v6Nt94aNC0MRW8MUy7cwRrFBw8h4Avm4EJGZldBcrxNareE
	fofYMSQsl1R7hl1mZOuBaRYCUXcAmxronaPvtmdJ5DrQJO36bH05qvnCILN4hHcChd9Z2fnUwuf
	fh8wTRBMEcabHliIanYPXCKa5Z+h+8cx9hhpYNkeBTGPt3K7oG3IXJFEcu/qVtiH4AmJ+Lrb+7k
	4OE8n/wg1BsjY+57IT/ByszjPwkbAnaCVVsdi2CRy7SARi5s/MAI5zjrXUvMOEvKr0ECG9zSiqg
	3Jd/m2rK1Vxwp3VT0z1WNqGYQBNAMHPkNIhZ+W8LJE2B3x3n7lR8Vt+cDjRRV3v2MKEshb/GTFr
	HXs2yvX51jIW/iAp7jYhoaFBXOoFEwXWjKYfdq6PRPxDil9ISOPqBRAMiPrS8uVkw/MAT/G93Fv
	angogEa2VD00J5qBJ7O1Lj6o8t9aD0IyJi6uVCyuCfeyTkweZefmYAmZVVkQQYqWH44+Uy44TMe
	jtCcnyLPoPg7CilB3fSWbjLH9ZGIEZQto6LOK8C3gp/evQlLOdHgNz+PG1Kwi4cfdz2UFzl21hE
	N4aZ/I0GvMFpKznfCJOSGkYo10Bm6lnC9bVurfh3+0S5WYzUlenUeHvLkGWpkxed65rLiYoJA3E
	wxwvXjLXS+41cw3nig70jwK0X08Ywg1YV2yQIHPQkoAya92tVusQfmUGVam4iVIzpU/+SXUDo27
	EEfHWcjJLgo=
X-Received: by 2002:a17:906:9c89:b0:c3f:dce3:20d5 with SMTP id a640c23a62f3a-c52621ff886mr543510166b.22.1796612541761;
        Sun, 06 Dec 2026 19:02:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:20 -0800 (PST)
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
	yaojiale02@163.com
Subject: [PATCH ath-next v3 3/9] wifi: ath11k: push TXQs from BH work
Date: Mon,  7 Dec 2026 04:02:07 +0100
Message-ID: <20261207030213.849855-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_190223_394539_8A8EDFC8 
X-CRM114-Status: GOOD (  13.05  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v3: no change.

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


