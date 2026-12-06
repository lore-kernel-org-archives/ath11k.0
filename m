Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92276606A6B0
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IP6LE4YZ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=coG6mX48
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cG01X/EVm3hrIb5WQAw4OG6nUQExNWcwYlOdPJSSZeA=; b=IP6LE4YZSRbnZeC8WDtJseS0XI
	BrWuL02vOh8H6+MUwQFOcXex7z+S3BhqAMnF+rUltFGnCPGQUuRHuE0bCiZryt6Iv0rG4wSExsY6j
	l1+uoQoGLhAX6OlxXbxqAiK2aYL9eRSQrHV9DLLfN9cgomnPFafAc08dKl4j96rshV9rOGhtxXH1g
	lLHJcMYqbqZ6Sgc0NbuZ31JsYng6DZiVEJ3PIObRYvjHiP4NUYcEW3e7rvpWrUwns/37n2AXzKTvg
	yub85rsiG+BmOzvBREY7rKNoAzyQ8p54mqUth/vSh4H8TmSMqj6bcwhxdyKLpNnSy5YkvVDZKVj7s
	3WkQ8YBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHc-00000004Bm4-1t4i;
	Sun, 06 Dec 2026 23:04:40 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHZ-00000004Blf-0Y0K
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:39 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c553eed3da8so130102966b.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598274; x=1797203074; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cG01X/EVm3hrIb5WQAw4OG6nUQExNWcwYlOdPJSSZeA=;
        b=coG6mX48AAZ9Se4x58SuaSHKMz+6X8qgoyF65oUla6JHEIKVqtQeuUYfTj8ECH2iY+
         KVQbsmlMrX17SDkqL7FcUhQrTn/RIdKVwAQ3pT7dUI9wCGmnzpTKnmJUFkLYbdGQc7ur
         MQ49BQvu/wPD0yIuAugk0XtAJfYdJ8sb9sCLE2UmF+I6V5KWZLu9FkpdkfFqAF0sE/b0
         KpBzMVB+8HUMg2ReAVcQMZMLqWDSHlej+hwkovzy45GBlx4qHYtXbZCNy/8haa3qLKVn
         sZh6sI0r5Pk4VQvym4r514Wd2xoQIUYS8Rj77cQDNqHoO97W/iFt6hAWx0g8VzKo+/Zd
         l+sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598274; x=1797203074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cG01X/EVm3hrIb5WQAw4OG6nUQExNWcwYlOdPJSSZeA=;
        b=NcA/IZoybdjzFa5mBk6ryA/NauhhQmxYxDWfYLbUYFBJZxg2KjPqn+z8KRjse9KaiA
         YCxgT2awaO1l9Rga9yZPIVE4k6Kn2+5U0HnaQiX1OgZ6ZzyYC4mEUIbu7Beiaqqqm4bJ
         OFEQe1XsbHoAwvDCMTQ5FBCSv+0q487+jFKFHO+xRK9wyJqhiJMxJ1rdn1+L+mozjfwc
         On7hzP+FC5/eS+9pZPw+2BK4SiUPpIhlVz0ZQK3NAzn43qWX05PDn7i3b+GtJQPv1YQB
         JhQkEuR8p+l+gYZ/F29aSbFQeMpwL03AwEP3LCttSajpcPBl/3MGdyHkK6AU1kHfGENw
         hjmQ==
X-Forwarded-Encrypted: i=1; AL+hErEzQ8MlnheOj3uAdWhdAEHaadTeV+b+V6goYSCdoBLu5SpvoRqBLC790AAIHsfsqU1p+JZkK48=@lists.infradead.org
X-Gm-Message-State: APuU4Z+Jwo1RUgTLLRuxAD01zUMDbuae2mJnNN4zBd0Ce/iaK5TGYzcT
	dsd7BwOd5Bw1JzlvxqrwmywRPg3yuDBXAInczNCCHe3kLmjYCDNs3NoITLIv/V5N3w==
X-Gm-Gg: AZFdTZeTb0WEHGg/mpQWl3HowjxL5Nm9iyB29Q89j0SO+CZiIb2wKdte9jZ7CXaha+n
	VNTO/UdXs/RfF8u2zI0EQhNEDGEmDmrNtrrtS15iepf276PF7StxHrmi5CMhzQ7+ROH3YQWYeXn
	eaN+5HVjDDXz8KVe9YuwgMFv5Fs1K6HyWueAEporBmwgAceK+3Lxm+MgntiHH3wSaB8c7h7v5Ho
	DDVtct7MYxM/sm7HlqEkICzfw+IGIynNqX9rhAVR5pgHojHLHSE6yQziXprNgVGFa1fBuWB0jwC
	le32mX6vYQd2pct36fRwwejg1ifvYEsH3Wb5uvKsKxLmCgOs3eWLXu0gUMclQ25Xs9xnd4Z7Pf6
	Z1HRAzGY639IBpvqw/M91qp+dsvomahWUcxSSFVNmAQDTSYWYUDxltxG1/qtVl6PjixFRKEa31P
	iTwXKAU8iY6AROSBjyhgtvqQ5cHuYkmq2SZfrT6LzdIIVKifNu1+MsEGoDpCrYSu6iR2T55YDrA
	KQHlvSP3NSwyHPwWFzcZiPg0LjKqbMoH9G6Ir9UmchmdHHwhOuKSBS3/3Zl9Sh4kxzu9IQTdTg3
	ruYYdf1zEVq28yG3FG7UBkt4Lb3nzl2WNp1HoMbA+zCx4dpijsvF1SvPYPF9+7/ZEHHdrjPaJ1U
	Bke3rVSxGrEwgUGM10lwfh77tzxxK+DIT72+kQfPi72VQubhwXEBSvE/cJU9XNW01OGb3K8nLbC
	M3qqiyIFppaX6FayRNFpDYiD6fKvpvUU1fvOJenKQ7iKr//DCSoJKa680HnVEfEEtj4gHRFWVjb
	/OxCZBWsBL/DkJgkU+PmTRNn2uSFmXZEK7vl/ff30+ryhoxOzzECWGaRmOojahY2GcpSvF/4VlX
	+KP5XuSh+OaXJ3TGJKSonT/SSKGN4B8PRp7Hx6dI4KY=
X-Received: by 2002:a17:907:8e08:b0:c55:5db6:a65d with SMTP id a640c23a62f3a-c555db6a796mr91024166b.41.1796598274592;
        Sun, 06 Dec 2026 15:04:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b4013a8sm371375666b.56.2026.12.06.15.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ath11k@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mac80211: let a restart supersede a running reconfig
Date: Mon,  7 Dec 2026 00:04:33 +0100
Message-ID: <20261206230433.619549-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150437_247834_42AFE73B 
X-CRM114-Status: GOOD (  23.43  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A driver whose firmware crashes again while ieee80211_reconfig() runs
calls ieee80211_restart_hw(), which stops the queues, sets in_reconfig
and queues restart_work again. The running reconfig carries on: driver
calls fail on the dead firmware, ieee80211_reconfig_stations() warns for
every station state it cannot restore, a failing ->start() or
->add_interface() makes mac80211 shut all interfaces down although a
restart is already queued, and the end of the reconfig clears
in_reconfig and wakes the queues that the new request stopped. Until
the queued restart_work runs, frames are transmitted to the dead
firmware, and ieee80211_rx_list() no longer drops received frames.

wlcore, for one, gets there: wl12xx_init_fw() sets its state back to on
when the reconfig adds the first interface again, a firmware error after
that queues its recovery work, and that work calls ieee80211_restart_hw()
holding only the driver's own mutex while the reconfig still runs.

Treat a reconfig as superseded when restart_work is pending again, and
document that a driver may request a restart this way. A failing
->start() or ->add_interface() then ends the reconfig without the
failure handling and without a warning; the interfaces rolled back after
a failing ->add_interface() are not warned about until the queued
restart adds them again. A station that cannot be restored is not warned
about either, and at its end the reconfig keeps in_reconfig set and the
queues stopped for the queued restart. ieee80211_restart_work() sets
in_reconfig and stops the queues itself as well, since a reconfig that
ends between the two steps of ieee80211_restart_hw() still clears what
the first step set. A resume keeps its failure handling, which also ends
the resume.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I used Claude (Anthropic) to help write these patches.

 include/net/mac80211.h |  9 +++++++
 net/mac80211/main.c    | 10 ++++++++
 net/mac80211/util.c    | 56 +++++++++++++++++++++++++++++++++++-------
 3 files changed, 66 insertions(+), 9 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..30f4aa13f9869 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -5421,6 +5421,15 @@ void ieee80211_free_hw(struct ieee80211_hw *hw);
  * calling the ->start() operation. The driver will need to reset all
  * internal state that it has prior to calling this function.
  *
+ * The driver may also call this function while mac80211 reconfigures the
+ * device for an earlier restart, for example from an operation of that
+ * restart that found the hardware gone again. That reconfiguration is
+ * then superseded: a failing ->start() or ->add_interface() ends it
+ * without shutting the interfaces down and without a warning, a station
+ * that cannot be restored is not warned about, the queues stay stopped
+ * when it ends, and mac80211 starts over with the ->start() operation of
+ * the new restart. This does not apply to the reconfiguration on resume.
+ *
  * @hw: the hardware to restart
  */
 void ieee80211_restart_hw(struct ieee80211_hw *hw);
diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb84..24bcc08a32272 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -483,6 +483,16 @@ static void ieee80211_restart_work(struct work_struct *work)
 	rtnl_lock();
 	/* we might do interface manipulations, so need both */
 	wiphy_lock(local->hw.wiphy);
+
+	/*
+	 * ieee80211_restart_hw() set these, but a reconfig that ended after
+	 * it ran and before it queued this work cleared them again.
+	 */
+	ieee80211_stop_queues_by_reason(&local->hw, IEEE80211_MAX_QUEUE_MAP,
+					IEEE80211_QUEUE_STOP_REASON_SUSPEND,
+					false);
+	local->in_reconfig = true;
+
 	wiphy_work_flush(local->hw.wiphy, NULL);
 
 	WARN(test_bit(SCAN_HW_SCANNING, &local->scanning),
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index 155c4b66cfac1..070299fb50230 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1747,6 +1747,16 @@ static void ieee80211_assign_chanctx(struct ieee80211_local *local,
 	}
 }
 
+/*
+ * The driver requested another restart while this reconfig ran, see
+ * ieee80211_restart_hw(): its calls may fail, and the queued restart_work
+ * reconfigures the device again.
+ */
+static bool ieee80211_reconfig_superseded(struct ieee80211_local *local)
+{
+	return work_pending(&local->restart_work);
+}
+
 static void ieee80211_reconfig_stations(struct ieee80211_sub_if_data *sdata)
 {
 	struct ieee80211_local *local = sdata->local;
@@ -1757,14 +1767,17 @@ static void ieee80211_reconfig_stations(struct ieee80211_sub_if_data *sdata)
 	/* add STAs back */
 	list_for_each_entry(sta, &local->sta_list, list) {
 		enum ieee80211_sta_state state;
+		int err;
 
 		if (!sta->uploaded || sta->sdata != sdata)
 			continue;
 
 		for (state = IEEE80211_STA_NOTEXIST;
-		     state < sta->sta_state; state++)
-			WARN_ON(drv_sta_state(local, sta->sdata, sta, state,
-					      state + 1));
+		     state < sta->sta_state; state++) {
+			err = drv_sta_state(local, sta->sdata, sta, state,
+					    state + 1);
+			WARN_ON(err && !ieee80211_reconfig_superseded(local));
+		}
 	}
 }
 
@@ -1916,6 +1929,7 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	bool sched_scan_stopped = false;
 	bool suspended = local->suspended;
 	bool in_reconfig = false;
+	bool superseded;
 
 	lockdep_assert_wiphy(local->hw.wiphy);
 
@@ -1973,6 +1987,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	 * the error.
 	 */
 	res = drv_start(local);
+	if (res && !suspended && ieee80211_reconfig_superseded(local))
+		return 0;
 	if (res) {
 		if (suspended)
 			WARN(1, "Hardware became unavailable upon resume. This could be a software issue prior to suspend or a hardware issue.\n");
@@ -2013,7 +2029,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		/* in HW restart it exists already */
 		WARN_ON(local->resuming);
 		res = drv_add_interface(local, sdata);
-		if (WARN_ON(res)) {
+		if (res) {
+			WARN_ON(!ieee80211_reconfig_superseded(local));
 			RCU_INIT_POINTER(local->monitor_sdata, NULL);
 			synchronize_net();
 			kfree(sdata);
@@ -2030,8 +2047,10 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		if (sdata->vif.type != NL80211_IFTYPE_AP_VLAN &&
 		    ieee80211_sdata_running(sdata)) {
 			res = drv_add_interface(local, sdata);
-			if (WARN_ON(res))
+			if (res) {
+				WARN_ON(!ieee80211_reconfig_superseded(local));
 				break;
+			}
 		}
 	}
 
@@ -2050,10 +2069,22 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 			    ieee80211_sdata_running(sdata))
 				drv_remove_interface(local, sdata);
 		}
+		/*
+		 * The interfaces rolled back are no longer in the driver, the
+		 * others are as after a restart request; operations on them
+		 * until the queued restart runs must not warn.
+		 */
+		if (!suspended && ieee80211_reconfig_superseded(local)) {
+			local->reconfig_failure = true;
+			return 0;
+		}
 		ieee80211_handle_reconfig_failure(local);
 		return res;
 	}
 
+	/* all running interfaces are in the driver again */
+	local->reconfig_failure = false;
+
 	/* add channel contexts */
 	list_for_each_entry(ctx, &local->chanctx_list, list)
 		if (ctx->replace_state != IEEE80211_CHANCTX_REPLACES_OTHER)
@@ -2349,7 +2380,13 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	if (local->open_count && (!suspended || reconfig_due_to_wowlan))
 		drv_reconfig_complete(local, IEEE80211_RECONFIG_TYPE_RESTART);
 
-	if (local->in_reconfig) {
+	/*
+	 * A restart requested meanwhile stopped the queues and needs RX kept
+	 * off until its own reconfig has run.
+	 */
+	superseded = ieee80211_reconfig_superseded(local);
+
+	if (local->in_reconfig && !superseded) {
 		in_reconfig = local->in_reconfig;
 		local->in_reconfig = false;
 		barrier();
@@ -2363,9 +2400,10 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		}
 	}
 
-	ieee80211_wake_queues_by_reason(hw, IEEE80211_MAX_QUEUE_MAP,
-					IEEE80211_QUEUE_STOP_REASON_SUSPEND,
-					false);
+	if (!superseded)
+		ieee80211_wake_queues_by_reason(hw, IEEE80211_MAX_QUEUE_MAP,
+						IEEE80211_QUEUE_STOP_REASON_SUSPEND,
+						false);
 
 	if (in_reconfig) {
 		list_for_each_entry(sdata, &local->interfaces, list) {

base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
-- 
2.53.0

