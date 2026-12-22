Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1932C606A31A
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t/MhjShj;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Vaum/8Em
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=; b=t/MhjShjhJglP22N8EV1m2wFqW
	nUzgLWBAdzD5i3VQnFAwf1KoG3qKmrFPIE7cd71k0wk7xGurWldx6L08jDj4cDHmL+fCzq7haPbcI
	GLdzVtEFEzvUwX0W/r/Dj1QqCe4YySLILEc8zEnzEoBqfe3H4++1xsFEYf8TfZ5pIZjNgdYNVq62K
	vdJO6LKppbsKs4UdUTfWSafoek+4M6T1y91ZCd5BXdQgKsoroXu4npxjZe56QnQ/+i9XX3uxm8ln6
	5u01HSfupS2xCH/spAO54ZUM/icleoy1PxUkdZ9UcDoAllas3vsueBo8eJYuMrwDtoarAaDotmvyJ
	ywukS1RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8j8-0000000Bl7P-3gcv;
	Tue, 22 Dec 2026 22:53:03 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8j6-0000000Bl71-2i9W
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 22:53:02 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so1766509a12.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 14:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797979978; x=1798584778; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=;
        b=Vaum/8EmkmCRQMBPLfssOV9vf2DcS56ffhxT1qrMmSErdlBHfhlFmf5L/voZEUChPf
         RyOqmk4LkCEGUVKdb+w6FUR0rKJ1qFZoSwI4yo+Z6MhYUBr/CKnYKO9zVgA2oP7nLIRN
         v/CkdSaVRuXLvU853ggo3iN7zYhGb2yXe/EvS7ZE8+95sbfukI6xGhAGpe2NDILvAV3R
         Oly1HoGTFLtj3fke13KcFXnrdNuLUUh2D5jM7Me4cEP75DIla7tgDj/JrCVmFVbP+wZO
         Ifl7n0i+YQCqWfrOTsUvkZdkhUBpxdkaeHA6ZvJCziyNgkuJqRUDjVLfq+cXMLflLVrl
         4yoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979978; x=1798584778;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntPTmhlpMAeowqByJeoGCBGcB2cNllOlVeHABnvlMck=;
        b=GX6FwprOL1d5dtsYaBSEDhwDE/MqAei17z62e2ZRKba12ZXp6fxN5obVxuIvkKfluw
         ob1QR1rw396igUDB0roh3YYCQXtUpEOy92MsJfsV+KcIvvTupP67uLCllXMGVDQMm9wy
         GPVkxCOkTV/4cQSmhrOTkuY/ZKvYAwf2S34T9zSEPKvPTJfNIB9GNFGrYEaMWunLaUBU
         nRJ+4S+yqBJQIxjjVjnjGsIaZ2ACjVqpQ6kJ670paoN0wtlW9Y2oZogLvlw81qeWyQ7t
         CK/RO2VyD3li5YI7G57/r3NMt0wa7nXVELH798gBpBnRYs/KgT/VuyGG+5jG6k8/sqoP
         5bmg==
X-Forwarded-Encrypted: i=1; AL+hErHwr9SM1hYonrLn+bgo//io9Dazt6gSxwZgSbdib2CQy7eGBZYZct3i/UOxOF82Q3o0tndRRKg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGWXCL4EF7y5thrgwPLB73/OC95lmOdM7ryJirgk1WBxeMjqFwa
	hkG1FgFynu+78o+OW5/vBHlyWn4SoO76XybOdaz2z9Zwanu8Jy4BAdxX8i3OuJEVCw==
X-Gm-Gg: AZFdTZdGIv47iCIfJJSkOaHlB3V2xaCuREdwXFSOgw7SCh08c69/5I6sy43M+/UfcQ6
	4evtb1vrsLsiwH8YcraMG00YOMZz/iJ1s/hoHiXwkXL5R8aXZbAE6HASnt7VAz7snu5RL/Rqw0g
	ruqGhDKCRzbgx89SGP4vBRVtKP8k3Zsyxhr77YrHuXuT+7T6zHqT1eTWtgeMS2FqYEXsS0RrrRj
	NVDx/RI3zjhSQdgJCAR16mmIf6OWObyiVzPb9j9rSUg6vXLeyEHuQ+fwe+H5GeEAa0LDMRFMidX
	9xSye4zn2ee9fLbxltlgPxcyWFzNbxmPmiEcRGr+XvE44loIJanb4fJ6rW04Cbe6z4q/zOvbtiA
	bvYx57q99x9XOShZo3/7GqJlXqSpAr7X7Q5y+rX90tQaDpiB3C1sc5iF2dHCJaBWdwzjb6a4C//
	JVH5kMqraAdONsYindLifhnPpeFtUEsRIUt/xMirhGtsZ7ZSUyTu9s5hhs2nWZYdk1gdf7QphLC
	cFw+rmHbfKOJisroMV4aklscj0j+X2nGXx38cmw7VLJwD1NP1WB4twnBF3VKa63zcjESnUEafPh
	lrfgXemH5mRSZ3dCSgPPVIjCEHUK26hWy0vXiytrCD5esYDBt4THVbPd4mKgDeJdRQ2MtfpY54r
	t+NrksRt81wEK6FPvMvs3SZ/rNgNjw1yA1tNMOIICWG4hqV7Z4z1jR+tWWW86pj4IH6p/KRUjg3
	4WfZixRXJwphUn5mQNrRC+i20ot7cM0y99v89c03Y8UyOUTp64hpuvZBf4t1ziRqqFjCIGNPTeV
	4Z42B2JVZ+gqWhwvHI4pp7kVX+1N8vTeG/dXM2UHhN4xxfgUw16REcBWyReJriduI+9wh12dbQK
	OJ9jFmFeliuTg7YyPOxc8o6UUDstMY4=
X-Received: by 2002:a05:6402:4504:b0:6d3:46bb:719a with SMTP id 4fb4d7f45d1cf-6d346cab9c0mr1971076a12.41.1797979978592;
        Tue, 22 Dec 2026 14:52:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm796509a12.13.2026.12.22.14.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:52:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: "John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ath11k@lists.infradead.org
Subject: [PATCH wireless-next v2] wifi: mac80211: fix a restart requested during a reconfig
Date: Tue, 22 Dec 2026 23:52:56 +0100
Message-ID: <20261222225256.1828950-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_145300_723087_3C1760BC 
X-CRM114-Status: GOOD (  21.09  )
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

A driver can call ieee80211_restart_hw() while ieee80211_reconfig() is
still running, e.g. mt7996 does when an MCU command times out. When the
running reconfig then finishes, it clears in_reconfig and wakes the
queues, so the second restart runs with TX and RX enabled. And if
->add_interface() fails in the first one, all interfaces are shut down
even though another restart is already queued.

Set in_reconfig and stop the queues in ieee80211_restart_work() as well,
under the wiphy lock, and end a reconfig early when another restart is
queued. A request that comes in just before the reconfig finishes can
still have the queues woken until ieee80211_restart_work() runs, but
that is no different from the time before the driver notices a crash.

Fixes: f2753ddbadb0 ("mac80211: add hardware restart function")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I used Claude (Anthropic) to help write these patches.

Tested with mac80211_hwsim changed to request a restart from inside a
reconfig and to fail from there on, with KASAN and lockdep, 3 runs each:
without the patch the AP goes down when ->add_interface() fails, and 74
to 104 frames of a flood ping are given to the driver during the second
restart. With it the AP stays up and there are none.

v2:
 - rewritten and smaller: return early instead of going on with the
   warnings disabled
 - handle a failing ->start() like any other, local->started was wrong
   otherwise (Sashiko)
 - don't call ->reconfig_complete() if there's another restart (Sashiko)
 - never return early in resume (Sashiko)
 - return before IBSS and NAN are configured, that still warned
   (Sashiko)
 - return before the virtual monitor is freed, which leaked its channel
   context (Sashiko)
 - return before interfaces are rolled back, which broke the debugfs
   directories of MLD links (Sashiko)
 - return before an MLO station is reduced to one active link, the
   others could stay off (Sashiko)
 - not changed: a crash while channel contexts or stations are added can
   still warn, and in the second case leave an MLO station with one
   active link
 - say in the commit message that the queues can be woken for a short
   time (Sashiko)
 - drop the kernel-doc, add Fixes
v1: https://lore.kernel.org/r/20261206230433.619549-1-julius@bairaktaris.de

 net/mac80211/main.c |  7 +++++++
 net/mac80211/util.c | 18 ++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb84..cdf51b5a5e065 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -483,6 +483,13 @@ static void ieee80211_restart_work(struct work_struct *work)
 	rtnl_lock();
 	/* we might do interface manipulations, so need both */
 	wiphy_lock(local->hw.wiphy);
+
+	/* an earlier reconfig may have undone this since the request */
+	ieee80211_stop_queues_by_reason(&local->hw, IEEE80211_MAX_QUEUE_MAP,
+					IEEE80211_QUEUE_STOP_REASON_SUSPEND,
+					false);
+	local->in_reconfig = true;
+
 	wiphy_work_flush(local->hw.wiphy, NULL);
 
 	WARN(test_bit(SCAN_HW_SCANNING, &local->scanning),
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index c8c9ee63c1103..3ba1e705e37d2 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1927,6 +1927,13 @@ static void ieee80211_reconfig_ap_links(struct ieee80211_local *local,
 	}
 }
 
+/* restart_work is queued again and will redo a reconfig that is not a resume */
+static bool ieee80211_reconfig_superseded(struct ieee80211_local *local,
+					  bool suspended)
+{
+	return !suspended && work_pending(&local->restart_work);
+}
+
 int ieee80211_reconfig(struct ieee80211_local *local)
 {
 	struct ieee80211_hw *hw = &local->hw;
@@ -2037,6 +2044,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		/* in HW restart it exists already */
 		WARN_ON(local->resuming);
 		res = drv_add_interface(local, sdata);
+		if (res && ieee80211_reconfig_superseded(local, suspended))
+			return 0;
 		if (WARN_ON(res)) {
 			RCU_INIT_POINTER(local->monitor_sdata, NULL);
 			synchronize_net();
@@ -2054,6 +2063,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		if (sdata->vif.type != NL80211_IFTYPE_AP_VLAN &&
 		    ieee80211_sdata_running(sdata)) {
 			res = drv_add_interface(local, sdata);
+			if (res &&
+			    ieee80211_reconfig_superseded(local, suspended))
+				return 0;
 			if (WARN_ON(res))
 				break;
 		}
@@ -2096,6 +2108,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 
 	ieee80211_configure_filter(local);
 
+	if (ieee80211_reconfig_superseded(local, suspended))
+		return 0;
+
 	/* Finally also reconfigure all the BSS information */
 	list_for_each_entry(sdata, &local->interfaces, list) {
 		/* common change flags for all interface types - link only */
@@ -2366,6 +2381,9 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 		}
 	}
 
+	if (ieee80211_reconfig_superseded(local, suspended))
+		return 0;
+
 	/*
 	 * If this is for hw restart things are still running.
 	 * We may want to change that later, however.

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0


