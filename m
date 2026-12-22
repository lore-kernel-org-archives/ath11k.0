Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAB1606A334
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3cN2ky2S;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lXsI3liQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JRd9MPBvMqpzGqzATQIvRo73CCh+aHx0k7hxtJTqVTY=; b=3cN2ky2SOcnA6Wxl9VvC0vsOf0
	+8i/5z5UxMBXwAiV8NZZ86/qasQnbbU68mW4Sc3EBN7Zm8z6yooqrTf11iZ+RB0ry7SPdJ+K/CbY1
	BhwPRrgHWHlQYyqblx77lZFzNdNTNV1LIOPwqlo/reAJqqCfhYs2zPtMC4BJ/KVKwlaEj7BB5j323
	e/wkE0wLF2stj4aM663aC91/xeE3auMbTKsnvP4Gw7zo64Pq4vYS/ZUTalwVAsC7ssp3oM4rMWFH8
	OuEIQxPryenDbmPKD5RdYxA3s8glQQwJidAf6dgBesyz+qjk8nMNaPiIHcdya0liu345VPbynRmXy
	Sr2sA9eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5S1-0000000BMRD-0XGv;
	Tue, 22 Dec 2026 19:23:09 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rn-0000000BMAa-0emU
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:23:07 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c5678b92ac1so172515266b.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967373; x=1798572173; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRd9MPBvMqpzGqzATQIvRo73CCh+aHx0k7hxtJTqVTY=;
        b=lXsI3liQ8OcuNrxJ9s+ETkuCq57Yg5bUsQILUggT5vul//xseB+Ij01hmpRJI/VllZ
         NhdO3QokCZ7lWXZyH4qbjx3aAfK+mRZfYH4GW6nO045EuMRGb4ME46HY0Re0ORUW0JSr
         aXcyh/wvll9dlLl4VwmlvKGz2F7ngyeRBL4s6gYkLMgy9WDh8HHojdTH/j7pGaW+aoP6
         Xs9LzlSxhvffu3f4wQT3LIEnQh0APO5l4tU1uGxuqokigkn4UOxizZiWvhSE0ra5Guiv
         ljIbfw7Ym3+wc7YkAy3NEUgwATL6toHdcK0SgU65f7niql5yhLgrcfO4FZHJ8ukRzqOF
         /faw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967373; x=1798572173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRd9MPBvMqpzGqzATQIvRo73CCh+aHx0k7hxtJTqVTY=;
        b=R7/FmHAVpynSzTOez3ZZj6oBQWoEeC/E9azxGsPr+P7Vma9v/YJXGD5Z2KXKd8i78s
         R5eEYu0YGfZRg9JhL9T7cy28V+Zf1I/HbRxCM1+l76PW3d2z85NxyIpNaoEwwXwRqZ+d
         4dnwPiMH2dJygurwnqAW9DEkXSL47DCYryEY6QvN8tNA0eMU9SJRGi0yxCoHdM8SSnMD
         hYQcOuTcNGVdblV6lWYEaEFLY/1sH12Yb0+wQurTHcWIQdzbmo4srA711HQefDvNWDGE
         qg+voonXJjws1RNMOW3n7qnblz2eS6V8ioEQx43VeDrZhHDRJgR1RBVciHw/CApSee5V
         IE2g==
X-Forwarded-Encrypted: i=1; AL+hErGL8xtep01Hfht0Y5ojb+De02sq8nt96zXjFOMkQec5VDWpoxQdI9xz6b6Qq5DH9kv6HSges/U=@lists.infradead.org
X-Gm-Message-State: AB4q+uGEuZhYMPuKFV18oLklp9orfPOqul7sd5OESENsUCXxrV/I8k6+
	9V/xOHHL0sZERcwYkkYQ0MDATcTmDdoGFXmCuFkUNY8vOunRvArLFBlnIWjN3uy0kA==
X-Gm-Gg: AZFdTZctox7Kg6kjii4fJIB53LJ0IXDhH0IpdKIHTCzSsecgfZYE2d9ZnQAyKHzwvkC
	LQXFEOpl1X8M8oBUU8UjzzjxhSLDdAF8yeNlJFyT8/f/VnR6UUGkei7qIhrKXlp48qoFOIJUsDG
	Xry+B8Z7L5KaMJpJ/wDmqLCCHC28USSWRP57JdaxlkDgPBIdagnhs1wYwWMImUa8gLGd0iIiedK
	FeY4yeza8+6oAvnLymQvQ/k9qD5ekWs8+NaIJvLZP+nBl3tPqQZXHqH3MP0cfUBnoImM0GkGv5n
	CuC9691QJhYb22QVZbxOAypl+fbZu5z7nwPst6Qrz21tqcxU34BODp4kIzziKJwsoC3k4jDXZWG
	p+LgQeMbF8VHEF5Q8xur7+NziFz6hDg3JlW5q2/3LO+J0c+lJYHkH98QXvh+Xcg8sUxHtW/Mc9+
	81Gjtep+69qXSTMP9VnCfwCw+zYO2mN0c1ZO3w92CFTMg8rQkZqVOPu4793vjJDYP3fR2U1ORv1
	VnKF79+W9MHQQTMy3T6O2I4GoriZTnoYgF1V1y4GdujP1aOHkioIxlZC3aBVAlC1GSvvZVQL0fe
	i9ZlLjuGNGmptj6uPg9NzMR2Aebj7xD6C8L0bfn4BGrss6bivqN2+rL2+ewwjQHtgM4EC+jz3Fw
	aiAAyBIR7V85GzudVwweqUA6UZw9ilSoWNp+eMy/M/fLdNq9ZEywHCVEYiArqgaBr14eLgG/Ml6
	hRk6+Xcmf2A2wQNJYUmb0qrlkmtlZjZ5SDLx4KvwyfpmBQ9yH6jdgoIiyB9lZ8qM8FbXerEm8Qu
	jVA4lmrylo48iRUkorsTa1zKBryDLxh92FNvxIb2eAh/y56OYXtL44JpnFQUlFXHW3U+W+LiZqE
	vhN7zWnXoPnAC/DsF+GyM0Me61Sb1gc=
X-Received: by 2002:a17:907:86a5:b0:c56:c70a:7fcc with SMTP id a640c23a62f3a-c59ea801397mr206655666b.15.1797967373225;
        Tue, 22 Dec 2026 11:22:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm279043866b.7.2026.12.22.11.22.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v2] wifi: mac80211: let drivers set the AQL limits of a station
Date: Tue, 22 Dec 2026 20:22:51 +0100
Message-ID: <20261222192251.300302-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112255_246214_D8A48776 
X-CRM114-Status: GOOD (  20.53  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every station gets the same AQL limits, 5 ms and 12 ms by default. How
much airtime the hardware needs queued to stay busy depends on the
station, though, and whatever is queued beyond that only adds latency.
ath11k can tell from the PPDUs it sends to a station.

Add ieee80211_sta_set_aql_limits(). The limits of the radio stay the upper
bound, and limits set through debugfs win over the ones of the driver.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
The ath11k patches that use it are 2/3 and 3/3 of [1] and go to ath-next.
With them, an IPQ8074 access point under downlink TCP load delivers a UDP
probe to the station with a median / p99 delay of 10.7 / 21.1 ms instead
of 11.4 / 25.2 ms, at the same 84 Mbit/s (3 runs each, on OpenWrt).

v2: sent on its own for wireless-next, shorter message and comment, no
functional change.
v1: https://lore.kernel.org/linux-wireless/20261129144219.1443259-2-julius@bairaktaris.de/

[1] https://lore.kernel.org/linux-wireless/20261129144219.1443259-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

 include/net/mac80211.h     | 17 +++++++++++++++++
 net/mac80211/debugfs.c     | 19 +++++++++++++++----
 net/mac80211/debugfs_sta.c |  8 ++++++--
 net/mac80211/sta_info.c    | 37 +++++++++++++++++++++++++++++++++++++
 net/mac80211/sta_info.h    |  7 +++++++
 net/mac80211/tx.c          |  4 ++--
 6 files changed, 84 insertions(+), 8 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..cf7186fb54760 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -6955,6 +6955,23 @@ ieee80211_txq_airtime_check(struct ieee80211_hw *hw, struct ieee80211_txq *txq);
 u32 ieee80211_txq_aql_pending(struct ieee80211_hw *hw,
 			      struct ieee80211_txq *txq);
 
+/**
+ * ieee80211_sta_set_aql_limits - set the AQL limits of a station
+ *
+ * For drivers that know how much airtime their hardware needs queued for a
+ * station. The limits of the radio for @ac still apply on top, and limits set
+ * through the debugfs file of the station win over these.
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
index 99d777b4930ae..d109c4292e386 100644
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
index b4913b9a6244c..d345683ffad91 100644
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
index ed12ceb05b216..f597c9a1871b4 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -4336,13 +4336,13 @@ bool ieee80211_txq_airtime_check(struct ieee80211_hw *hw,
 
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

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0


