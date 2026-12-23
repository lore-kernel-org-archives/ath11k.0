Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A836606A338
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yjnjlBHq;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bAePBIiM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=; b=yjnjlBHqpKopdp
	LCHBs0qkPmnBNDEf4BMfC7IOuSSdwl3bQWiKmIs2dNpY1TdgUWdl8cLypn4nKH7RhEWbUxoPhYpe9
	QuMSYe88EG+wrQHiBLIjQC2aPGDjgvB426XhEocYsZO+zYTcTu8sKZNhnokZ4eg8iu2ENfIXsrcDv
	W53D4i7LoRnBsGRZF1ijisa7qcsGNP7LgGzQqLP7L28iL1PsM9Cf0HPSMNNVbIl6YaLgJtCMkkj/l
	sqV4dqnLx3AklFrQVzrJK3G4+ylC5wNL6KrTP/dR/5BA55txKZPqxBUiRBwgQOJ67X3HOBWfq3R5t
	QHdJum+kzR3xk1pIrpAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLX-0000000D8mS-0itw;
	Wed, 23 Dec 2026 12:21:31 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLR-0000000D8c9-3xYM
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:29 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c56ac34384bso300983866b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028484; x=1798633284; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=;
        b=bAePBIiMTXcAEUoplrRKKyp+ZUBXeRm/PnnyYWoLYnr6meEnNRbHQe4JT9UXsfDK75
         SGre1J1kpPUjZCHtcypwo8XjVty+Apb5H2BbkLKo6b7HXbcrKSBRBTEHSIJ/lgZbLRjx
         fMjPR9eY716WgBeiN/NiBN6uwl47IKp7FAxzgc+6DUHDftyEJSr8iS2x21UhnniprZMm
         1K0HRi2GswA5srWnQ5fcdGml4ynWBMRSckrNJFJVEINtk5XkwIyFJgU6WwMTm7RZ7vmu
         58zcJ/E7hbC5Tn6X40JtHXvooopHkZ7qM1nM1gGfzi10+jhMhlJK9useXsftqNPCa9WA
         AZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028484; x=1798633284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nvCRGhArKy58tN3ayTfB+fiP5PzcTAq2PikoceH1vdM=;
        b=KY4YfcHlv6zygCPOrJMBLveMDrldr5bF3+PFHafMcZ4j1nqtE5Hd7I8qYBvNLMNkGn
         ozvQklgsGvzZmOxmZ3fWBs3J1R5XChU8QdjM1P+WdUbkRpcZKFxHM0GPt/RPN4eRlebp
         7nw3h37HBIddej7fqW1mB5lBr8fuhxaC6kbLN2dF0ZCATUTC5R/MkPaYATbdzc0gh3de
         bN3i9iz5YfhxH8tL4MesFW8dDbqaKVh6ohpFMNvrkSIiWJj6fARbW33csY5cRDQHkV+F
         qKTE7TNSdaB2ddoxHxYSYzNlf28e3RJHXdlxhLTF0IqFJQ6QMrKrnN6X7c3xUZPvEfnU
         TekQ==
X-Forwarded-Encrypted: i=1; AL+hErEthAD1jXfMpK7jEFqW4fo1CrZQry62bQPLg+VL8hqDuyh4lVehrJNkexrIakfwyJHryCJ8BWg=@lists.infradead.org
X-Gm-Message-State: AB4q+uH1aqlD/P4wOiqNOiufNpPRRPjwZg/JYJQhRqSy7THMvD72G0G9
	kJ7cYtLXCheehtSTq5tDESzCG5yHRgdrhfJdkNHVhD2JEd1DA9WdhSMInsAwVO0XQg==
X-Gm-Gg: AZFdTZdq7248qlv5SmIIEw6xKUPzNWuy2okBxgKnQubQq/n579f9UJkiKUZRZg9cdZx
	/XrHEjD9iAy+bGYbHUUxBjyzhG7TqxEkl8i/v+uKasd2ZS6vFqtchz3MvkmEHfAGAvEO7mrGK6F
	/cfF5mZdUXCP2BtweA4NVBbESqgs7YY0hDu4g2/v596bY373U9QoAeUiTrn67/XRDfN1ho+l4V+
	p/oT5Ci14hImVREhrgEpaVwS5GsQ3si8Gd1ZUqtyU8DGnLk8ps2fWN+Gw0NBR5eOEeSQkp8WxQf
	ovBJD0r0Mv+irGXJU6TMjkDH1QNwRTBWZt0JuA/HqIJuK60Hc64/Ke6oI4BubIhvyWdH7nChFgO
	1tagDXz1CUwS7K2elW326Du8H0eLvR7IXr1pj15wP7/iMdSpI58EfYDfc3hb31Lrywco9U3SbIl
	+Yc+Y9VtuiYTR36vvLuIP6Q/mu3NgAnvrTDv34us42wCzRb5Jckj4fT1EqFyC7foBkwxDG+BUM4
	VZCGiyavsNgQtMs0Vv109f0x8PU63vpfy1201hWcAOhGiUOCuklcgXpvyAbfjlzSUSrIwyqDvqq
	kJ2/uHTMhqbPzrjUwfOMSyc6SDIady4LuVKb87tL7m7Ld0IlknJOJSIk07nmgxPJkPh5u/pL07v
	h5W+QNc3+MifHgV2+P+OxziB6xalOr03hFeIDxFHAFCyvhvL5sKWVZEmeyet2pLFV2UGRncJq87
	BiDq9kbJSb9dt+0J0N00fvsq7NdT7lJnRt/1SDFyqxIhXmgCo+6bCwab5WR3iyqopSX+LwpvJz3
	mWUO4cKZVfQJtlbIOOyjX1UHx/6epud7jc4OflE+05jt95FtaCaAoNBfKtFZGZ+9aYvfwIVKmMu
	4hMpLfIUtx1OJ7ZB3GzQMcWAdd4Jy+bHZA==
X-Received: by 2002:a17:907:1611:b0:c59:90be:189d with SMTP id a640c23a62f3a-c59ea80eeb1mr379055266b.27.1798028483825;
        Wed, 23 Dec 2026 04:21:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:23 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 5/7] wifi: ath11k: do not send the old beacon on the new channel after a CSA
Date: Wed, 23 Dec 2026 13:21:13 +0100
Message-ID: <f26408fb792186a41796787055489ed87ef95106.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042127_151142_B1B44F31 
X-CRM114-Status: GOOD (  21.74  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the countdown of a channel switch ends, mac80211 calls
switch_vif_chanctx() and sets the beacon for the new channel afterwards,
in a work of its own for each AP. ath11k restarts the vdev in the callback,
installs the beacon again and brings the vdev up. That beacon is still the
one of the countdown. It names the old channel and announces a switch with
the full count.

The vdev sends it on the new channel until the work has run. The work waits
for the wiphy mutex, which is held until the vdevs of all APs of the radio
are restarted, one after the other.

Leave the vdev of an AP down after the restart and bring it up when
mac80211 has set the new beacon. A non-transmitting BSS is announced in the
beacon of its transmitting BSS, so bring it up after that one. ath12k waits
for the new beacon in the same way since
commit 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize
to avoid stale beacon").

mac80211 can also change the width of the channel context during the
countdown, with change_chanctx(). The countdown goes on after that, so keep
bringing the vdev up at once there.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  2 +
 drivers/net/wireless/ath/ath11k/mac.c  | 76 ++++++++++++++++++++++----
 2 files changed, 66 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 52326c9db6aac..9a808716db508 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -395,6 +395,8 @@ struct ath11k_vif {
 
 	bool is_started;
 	bool is_up;
+	/* restarted for a channel switch, waits for the new beacon */
+	bool csa_up_pending;
 	bool ftm_responder;
 	bool spectral_enabled;
 	bool ps;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 524dcbbddd7a9..cd37d07a98cf9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1707,6 +1707,48 @@ void ath11k_mac_bcn_tx_event(struct ath11k_vif *arvif)
 	ath11k_mac_setup_bcn_tmpl(arvif);
 }
 
+static void ath11k_mac_vdev_up_after_switch(struct ath11k_vif *arvif)
+{
+	struct ath11k_vif *tx_arvif = ath11k_mac_get_tx_arvif(arvif);
+	struct ath11k *ar = arvif->ar;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	arvif->csa_up_pending = false;
+
+	ret = ath11k_wmi_vdev_up(ar, arvif->vdev_id, arvif->aid, arvif->bssid,
+				 tx_arvif ? tx_arvif->bssid : NULL,
+				 arvif->vif->bss_conf.bssid_index,
+				 1 << arvif->vif->bss_conf.bssid_indicator);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to bring vdev up %d: %d\n",
+			    arvif->vdev_id, ret);
+}
+
+/* mac80211 has set the beacon for the channel that the AP switched to */
+static void ath11k_mac_csa_beacon_set(struct ath11k_vif *arvif)
+{
+	struct ath11k_vif *tx_arvif = ath11k_mac_get_tx_arvif(arvif);
+	struct ath11k_vif *iter;
+
+	if (!arvif->csa_up_pending)
+		return;
+
+	/* The beacon of a non-transmitting BSS is part of the beacon of its
+	 * transmitting BSS, which has to be up first.
+	 */
+	if (tx_arvif && tx_arvif != arvif && tx_arvif->csa_up_pending)
+		return;
+
+	ath11k_mac_vdev_up_after_switch(arvif);
+
+	list_for_each_entry(iter, &arvif->ar->arvifs, list)
+		if (iter->csa_up_pending &&
+		    ath11k_mac_get_tx_arvif(iter) == arvif)
+			ath11k_mac_vdev_up_after_switch(iter);
+}
+
 static void ath11k_control_beaconing(struct ath11k_vif *arvif,
 				     struct ieee80211_bss_conf *info)
 {
@@ -3584,6 +3626,8 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					    ret);
 		}
 
+		ath11k_mac_csa_beacon_set(arvif);
+
 		if (arvif->bcca_zero_sent)
 			arvif->do_not_send_tmpl = true;
 		else
@@ -7738,6 +7782,8 @@ static int ath11k_mac_vdev_stop(struct ath11k_vif *arvif)
 static int ath11k_mac_vdev_start(struct ath11k_vif *arvif,
 				 struct ieee80211_chanctx_conf *ctx)
 {
+	arvif->csa_up_pending = false;
+
 	return ath11k_mac_vdev_start_restart(arvif, ctx, false);
 }
 
@@ -7862,7 +7908,7 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   int n_vifs)
 {
 	struct ath11k_base *ab = ar->ab;
-	struct ath11k_vif *arvif, *tx_arvif;
+	struct ath11k_vif *arvif;
 	int ret;
 	int i;
 	bool monitor_vif = false;
@@ -7893,6 +7939,7 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			if (ret) {
 				ath11k_warn(ab, "failed to restart vdev %d: %d\n",
 					    arvif->vdev_id, ret);
+				arvif->csa_up_pending = false;
 				continue;
 			}
 		} else {
@@ -7911,22 +7958,15 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			continue;
 		}
 
+		if (arvif->csa_up_pending)
+			continue;
+
 		ret = ath11k_mac_setup_bcn_tmpl(arvif);
 		if (ret)
 			ath11k_warn(ab, "failed to update bcn tmpl during csa: %d\n",
 				    ret);
 
-		tx_arvif = ath11k_mac_get_tx_arvif(arvif);
-		ret = ath11k_wmi_vdev_up(arvif->ar, arvif->vdev_id, arvif->aid,
-					 arvif->bssid,
-					 tx_arvif ? tx_arvif->bssid : NULL,
-					 arvif->vif->bss_conf.bssid_index,
-					 1 << arvif->vif->bss_conf.bssid_indicator);
-		if (ret) {
-			ath11k_warn(ab, "failed to bring vdev up %d: %d\n",
-				    arvif->vdev_id, ret);
-			continue;
-		}
+		ath11k_mac_vdev_up_after_switch(arvif);
 	}
 
 	/* Restart the internal monitor vdev on new channel */
@@ -8635,6 +8675,8 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 enum ieee80211_chanctx_switch_mode mode)
 {
 	struct ath11k *ar = hw->priv;
+	struct ath11k_vif *arvif;
+	int i;
 
 	mutex_lock(&ar->conf_mutex);
 
@@ -8644,6 +8686,16 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 	if (n_vifs)
 		ar->prev_chandef = vifs[0].old_ctx->def;
 
+	/* The beacon of an AP is the one for the old channel until mac80211
+	 * sets the new one with BSS_CHANGED_BEACON.
+	 */
+	for (i = 0; i < n_vifs; i++) {
+		arvif = ath11k_vif_to_arvif(vifs[i].vif);
+		if (vifs[i].vif->type == NL80211_IFTYPE_AP &&
+		    vifs[i].vif->bss_conf.csa_active && arvif->is_up)
+			arvif->csa_up_pending = true;
+	}
+
 	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
 	/* A hit on the old channel is reported before the answer to the
-- 
2.53.0


