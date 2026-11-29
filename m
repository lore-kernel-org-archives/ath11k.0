Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19423606A696
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 14:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vShYKnWG;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WQVh+Q3F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=; b=vShYKnWGE8DNRk
	euEKRGYwMPxo04Fz9wiq2U3cy4jMO/K3EmLjMHrDUritNCqTfQw9q5Syz2daHewGHdn3Wm1xglka3
	A08tpl+cK7DERwnZetMZliJ0BPP2yz2p6vnvgG806uCzC+uskXq3KmqU0pPoUgIohkyDMDzXRxngF
	QKApBHyzehgHkcmbhuMfB+fP5x8hfQ3PdPCr673Uq9gFXVBSPATkjy1ZB/TfHEk9dBkRTG6xgaR1x
	VC8CHvz51yesHlT1kgGb+Orkd3V3gdRGXPKhoC7+PaBZ6nud+tc/RpfRkv4n+xEsbUF8h656NDhcp
	83fvW8jK/2538Ryi54Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg6n-000000028zl-1bCy;
	Sun, 29 Nov 2026 14:42:29 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg6l-000000028yT-12OW
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 14:42:28 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c516a192844so1069109666b.1
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 06:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963345; x=1796568145; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=;
        b=WQVh+Q3FJ0BefPvb+Jpwufim+IIlHeFdQPa/SoHSK24zLPquuur8ggz7CVxpgFafaA
         olRqpMDgTQOoEWIeZn2s1xZ6uC4qcGG4D79WD2MOq1hzvcDa5vPv+G72dUW7MvXU6ife
         HYYGsDDWL3kurlayRm3C8lQ6n4KvLfIWhtSln3er8xiYCqoYhLsxMpkK3B0b50RokAZT
         1vMu49Qo97nKPv5gtLtHohIHn1E8WJxnoz3ZfUMJVmmqVTwGpnPPbnvj3PuR0ugg0wV4
         oW0fLY0ekuR82WWpeeODTYhQU5zdz7ObgJG4izABOBBoA85Z/ifh8G+U+Ek9eBV2B3NB
         LWbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963345; x=1796568145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4V2GNtlw0iIXxL+4d0Qw64XkFdVUsewT3zAPi9W9wcg=;
        b=vwDQLCHhcgv9IZMo7O72vGKzD5hmUhBtZM9oIxvDfroQO5+mmYHZlGM9QkibcJQ+dC
         bCfu/CQxC9OP3fj7oABKcigleYGpHE19wbtcHXMzdrhLP2lP+ighlgJSVu2kxfiA2H3I
         v0YMEdp3Xm078k1Md0CANa2/vRDml3rN9t/SpxjV8fHeIo6HsVsy44FctIviqutPtc0g
         sVyiooMP9n3YeJ2IoofMsSJ4foiCF/0Kb9D0MaH/GoAvPEGLDt6FBJICcFmB9dSoh+9l
         pZAMteijAns5TrPRHr6VbOQ0rFxvKPBPSNWwJyA6a9yCC/nZQDzWhE3EBPeLQ5B5dpPR
         QRXA==
X-Forwarded-Encrypted: i=1; AL+hErHcrW60Z1RQOHGXTkNRcZyB6JIwjM6wLMjq23+qMsE/5hVqyVVx02DtWQpKPvULfUmAbj85knc=@lists.infradead.org
X-Gm-Message-State: APuU4Z836dn3CTk0WQoQUOLyASsYWUv6tZMDssqJqaKVNctKL/KenCj/
	fzHmcySErLv048LvIO0zh2OvRK2VKFnj5nASjajWxEI90G80eg/5e24uYt938R5Y/A==
X-Gm-Gg: AZFdTZen4dpxiP1+kZpx7weQhOm0vYBDqVKbdjWonoUkHzzYC6Jfe5fVKMxk0YUq4bH
	yp5g5u4vltMU0Wdszj9FhSsWF/cW6sbZwzgrHngWz8k1UjTIIvTlV9MFo+Fx4uEvHibFfBD+6F2
	cKbvaqZeng+3NX6yIDW4r8klhglFcIhDoJugnnC8MLkwUHa6gv5XwIwhPVwg+iCJ5JNEtZ/1yZT
	XcsWcflV/C1HMQGrZ1ibS2Is4nJKjdC76u2v59mmibCPKtkB7+WuBTsLGPtctau6eizX+kQTu9x
	xLLMKsIGMVmXYMzn5PervDhVsWdmcS6/MqOLI4egEjFBTTMe9/V1/qjoHlzCS+NV1F+DjODh/YO
	UzpZIxFaAY5W6IpaAC9KXd0Kt+dVOiV5vfM5p4JxwC8Iy3tE3TiiUeNBcqugmltZEMf1rFjOHGn
	7lTI8uCNLVDXfaFVoi1mKbxE3UE0EtmFXcSaIO2UjuFvkwKpmYpBR5b4za3Kth+7m1os6hdH4Sa
	PBsjLG2meW3UWsqyK0wcPCnfN9qUITUP8eEeujJqkdacB7TW/mCYLe6QjgjsQs3BVXjKT9sDZM1
	mhV+0YoKLpy0sdrLfMdsoU2PTKnOnuQbX+BLlsqydgSgRqljL/g1ixMG++tychDDG7JIycbCgqA
	DSl47bUZB+VX6dfnjWdUKTAiHyn9Rq4EO2Z0qt91YREIkMWpImaYM2a7O3WI9+OY7OLSbWA1lRv
	rufsEKaRu8z0F0L7AHQMKcG8pWKH0bYah4xvEN4fj3aQoGilhju2Na9WIv7xGAcj/yCkdY38w6I
	8nkEmNX048ewTCnmCfBLGvaaPCSZ9IPFtPVWrFMfOAMequ+cNANvc9n6f49SV/MVbnIrtND1c6m
	NMe9sbJS0qgy
X-Received: by 2002:a17:907:6c17:b0:c51:3cb6:5b11 with SMTP id a640c23a62f3a-c513cb65d73mr2470233066b.49.1795963345283;
        Sun, 29 Nov 2026 06:42:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 1/3] wifi: mac80211: let a driver set the AQL limits of a station
Date: Sun, 29 Nov 2026 15:42:17 +0100
Message-ID: <20261129144219.1443259-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144219.1443259-1-julius@bairaktaris.de>
References: <20261129144219.1443259-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_064227_335310_3D5872A4 
X-CRM114-Status: GOOD (  19.93  )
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

Every station starts with the AQL limits of the radio, 5 ms low and
12 ms high, and only debugfs changes them. The driver can know better
how much airtime its hardware needs queued for one station. ath11k sees
how long each station's PPDUs are and when their completions come back:
a station that gets a 1 ms PPDU every 2 ms needs a few milliseconds
queued, and every frame queued above that waits in the hardware.

Add ieee80211_sta_set_aql_limits(). The limits are capped at the
radio's, so a station cannot get past the AQL threshold any more than
before, also after a write to the radio's aql_txq_limit file. Limits
written to the station's aql file take precedence over the driver's.
The writers take active_txq_lock; ieee80211_txq_airtime_check() reads
the limits with READ_ONCE().

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/mac80211.h     | 21 +++++++++++++++++++++
 net/mac80211/debugfs.c     | 19 +++++++++++++++----
 net/mac80211/debugfs_sta.c |  8 ++++++--
 net/mac80211/sta_info.c    | 37 +++++++++++++++++++++++++++++++++++++
 net/mac80211/sta_info.h    |  7 +++++++
 net/mac80211/tx.c          |  4 ++--
 6 files changed, 88 insertions(+), 8 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..a224e74b7ac2e 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -6954,6 +6954,27 @@ ieee80211_txq_airtime_check(struct ieee80211_hw *hw, struct ieee80211_txq *txq);
 u32 ieee80211_txq_aql_pending(struct ieee80211_hw *hw,
 			      struct ieee80211_txq *txq);
 
+/**
+ * ieee80211_sta_set_aql_limits - set the AQL limits of a station
+ *
+ * A station starts with the AQL limits of the radio. A driver that knows
+ * how much airtime its hardware needs queued for a station sets the
+ * station's own limits for an access category here. They are capped at the
+ * radio's limits for @ac, and @low_us at @high_us, so the radio's AQL
+ * threshold keeps its meaning, also when the radio's limits are changed
+ * through debugfs. Limits written to the station's aql debugfs file take
+ * precedence over these.
+ *
+ * Context: May be called in atomic context.
+ *
+ * @pubsta: the station
+ * @ac: the access category, IEEE80211_AC_*
+ * @low_us: the low limit, in usec
+ * @high_us: the high limit, in usec, not 0
+ */
+void ieee80211_sta_set_aql_limits(struct ieee80211_sta *pubsta, u8 ac,
+				  u32 low_us, u32 high_us);
+
 /**
  * ieee80211_iter_keys - iterate keys programmed into the device
  * @hw: pointer obtained from ieee80211_alloc_hw()
diff --git a/net/mac80211/debugfs.c b/net/mac80211/debugfs.c
index 1a472e9d8cc90..7b28e2a893da9 100644
--- a/net/mac80211/debugfs.c
+++ b/net/mac80211/debugfs.c
@@ -285,17 +285,28 @@ static ssize_t aql_txq_limit_write(struct file *file,
 
 	guard(wiphy)(local->hw.wiphy);
 
+	spin_lock_bh(&local->active_txq_lock[ac]);
 	local->aql_txq_limit_low[ac] = q_limit_low;
 	local->aql_txq_limit_high[ac] = q_limit_high;
 
 	list_for_each_entry(sta, &local->sta_list, list) {
+		struct airtime_info *air_info = &sta->airtime[ac];
+
+		/* the driver's limits stay within the radio's */
+		if (air_info->aql_limit_drv) {
+			ieee80211_sta_apply_drv_aql_limits(local, air_info, ac);
+			continue;
+		}
+
 		/* If a sta has customized queue limits, keep it */
-		if (sta->airtime[ac].aql_limit_low == q_limit_low_old &&
-		    sta->airtime[ac].aql_limit_high == q_limit_high_old) {
-			sta->airtime[ac].aql_limit_low = q_limit_low;
-			sta->airtime[ac].aql_limit_high = q_limit_high;
+		if (!air_info->aql_limit_user &&
+		    air_info->aql_limit_low == q_limit_low_old &&
+		    air_info->aql_limit_high == q_limit_high_old) {
+			WRITE_ONCE(air_info->aql_limit_low, q_limit_low);
+			WRITE_ONCE(air_info->aql_limit_high, q_limit_high);
 		}
 	}
+	spin_unlock_bh(&local->active_txq_lock[ac]);
 
 	return count;
 }
diff --git a/net/mac80211/debugfs_sta.c b/net/mac80211/debugfs_sta.c
index 8d6b4a1bb8d66..5c4b39fe178c2 100644
--- a/net/mac80211/debugfs_sta.c
+++ b/net/mac80211/debugfs_sta.c
@@ -294,8 +294,12 @@ static ssize_t sta_aql_write(struct file *file, const char __user *userbuf,
 	if (ac >= IEEE80211_NUM_ACS)
 		return -EINVAL;
 
-	sta->airtime[ac].aql_limit_low = q_limit_l;
-	sta->airtime[ac].aql_limit_high = q_limit_h;
+	spin_lock_bh(&sta->local->active_txq_lock[ac]);
+	WRITE_ONCE(sta->airtime[ac].aql_limit_low, q_limit_l);
+	WRITE_ONCE(sta->airtime[ac].aql_limit_high, q_limit_h);
+	sta->airtime[ac].aql_limit_user = true;
+	sta->airtime[ac].aql_limit_drv = false;
+	spin_unlock_bh(&sta->local->active_txq_lock[ac]);
 
 	return count;
 }
diff --git a/net/mac80211/sta_info.c b/net/mac80211/sta_info.c
index e2ff3a242bb31..91c1ef0ded8f8 100644
--- a/net/mac80211/sta_info.c
+++ b/net/mac80211/sta_info.c
@@ -2625,6 +2625,43 @@ void ieee80211_sta_register_airtime(struct ieee80211_sta *pubsta, u8 tid,
 }
 EXPORT_SYMBOL(ieee80211_sta_register_airtime);
 
+/* the limits the driver asked for, within the radio's; under active_txq_lock */
+void ieee80211_sta_apply_drv_aql_limits(struct ieee80211_local *local,
+					struct airtime_info *air_info, u8 ac)
+{
+	u32 high = min(air_info->aql_drv_high, local->aql_txq_limit_high[ac]);
+	u32 low = min3(air_info->aql_drv_low, high,
+		       local->aql_txq_limit_low[ac]);
+
+	lockdep_assert_held(&local->active_txq_lock[ac]);
+
+	WRITE_ONCE(air_info->aql_limit_low, low);
+	WRITE_ONCE(air_info->aql_limit_high, high);
+}
+
+void ieee80211_sta_set_aql_limits(struct ieee80211_sta *pubsta, u8 ac,
+				  u32 low_us, u32 high_us)
+{
+	struct sta_info *sta = sta_from_pub(pubsta);
+	struct ieee80211_local *local = sta->local;
+	struct airtime_info *air_info;
+
+	if (WARN_ON_ONCE(ac >= IEEE80211_NUM_ACS || !high_us))
+		return;
+
+	air_info = &sta->airtime[ac];
+
+	spin_lock_bh(&local->active_txq_lock[ac]);
+	if (!air_info->aql_limit_user) {
+		air_info->aql_drv_low = low_us;
+		air_info->aql_drv_high = high_us;
+		air_info->aql_limit_drv = true;
+		ieee80211_sta_apply_drv_aql_limits(local, air_info, ac);
+	}
+	spin_unlock_bh(&local->active_txq_lock[ac]);
+}
+EXPORT_SYMBOL(ieee80211_sta_set_aql_limits);
+
 void __ieee80211_sta_recalc_aggregates(struct sta_info *sta, u16 active_links)
 {
 	bool first = true;
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index 5fda4771eee33..1e20b95e2ba49 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -147,8 +147,15 @@ struct airtime_info {
 	atomic_t aql_tx_pending; /* Estimated airtime for frames pending */
 	u32 aql_limit_low;
 	u32 aql_limit_high;
+	u32 aql_drv_low;
+	u32 aql_drv_high;
+	bool aql_limit_drv;
+	bool aql_limit_user;
 };
 
+void ieee80211_sta_apply_drv_aql_limits(struct ieee80211_local *local,
+					struct airtime_info *air_info, u8 ac);
+
 void ieee80211_sta_update_pending_airtime(struct ieee80211_local *local,
 					  struct sta_info *sta, u8 ac,
 					  u16 tx_airtime, bool tx_completed,
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index cb9ecac25a9cf..671149eaca788 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4329,13 +4329,13 @@ bool ieee80211_txq_airtime_check(struct ieee80211_hw *hw,
 
 	sta = sta_from_pub(txq->sta);
 	if (atomic_read(&sta->airtime[txq->ac].aql_tx_pending) <
-	    sta->airtime[txq->ac].aql_limit_low)
+	    READ_ONCE(sta->airtime[txq->ac].aql_limit_low))
 		return true;
 
 	if (atomic_read(&local->aql_total_pending_airtime) <
 	    local->aql_threshold &&
 	    atomic_read(&sta->airtime[txq->ac].aql_tx_pending) <
-	    sta->airtime[txq->ac].aql_limit_high)
+	    READ_ONCE(sta->airtime[txq->ac].aql_limit_high))
 		return true;
 
 	return false;
-- 
2.53.0


