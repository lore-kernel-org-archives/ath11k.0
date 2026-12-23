Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD410606A6A8
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F0USYzVe;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bQtS2WPy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=; b=F0USYzVeBOSm52
	Rj9tjCF/yVsFK6eOoYC8IKoHY6B1AzdTC8fHYgQXk6uH5YW9+moKVfQ76MDMQl9AnwJ8I0/eYPrUc
	4RBKnMFIKoCGmVa5WRavIWB21DZlt8ybvnwbs2BGd37q4tYcAly2hxlTCV0q/vSzN+kZgVK9HPyUT
	NIBXLniAbARYi3ajL22bvx4W0Kxzevj0q+evVTjZmlkxJZpHQQGpEbc55GvN+Y3JyHEaUxUTAZczQ
	0RM1I9duVNLm+5AotzQ/hzKxqGpxkdNYLd3rPhNc4yusiEYin2HX6fFnJxp/7VwmgK+7PpOMG4UGx
	pPxcE2X/OY7SqaM8/Tkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLO-0000000D8Z7-2IZX;
	Wed, 23 Dec 2026 12:21:22 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLL-0000000D8Wl-2RZ1
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:20 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5678b92ac1so263330566b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028478; x=1798633278; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=;
        b=bQtS2WPy+ewMe+n7jauGtHFs6gBMiqqMq7MrQzgaX1/quLoqNyVFlp5vIeiht3/nQ1
         G0oMGxGwUbzlzfv/V8nI4X37PvwFP8Xs9aJjW9Ct2OeG0vwR+Jb5/xLV5+ELFamWCCi/
         9XH0e44CI67DIZreo4F81yN6Hvd45/cY5kKSybIS1XM3Q5L88NXVRMlSWXz9GY01DbcW
         OGeGG44urVRhEsiAtnNtgu9f6OcT1T+i2OTlCZnGs6lGqxuVaCrp6mh+ttpndupTBWj6
         zrWya3lRweUQAowAlJSIQWvb4TJpIAeVzeZawwYixMkK8F3FY8tovudevvafRGKCp9yg
         sTBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028478; x=1798633278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYzBxHI6YIvwkuEWHbbbIzjv0F4YMc3b/+5W0DE2WIs=;
        b=qp/EYVoKY0K6sv9mcJLOaSPU+0OYxqvCKO4nnz7zDUxWaaM5+XgKCMB8HCbLDiIokg
         xpo5EXViXQZVYVG4K43h95BQKJowbsrDKpGAOogAScxuTDnNaEWHpgf/AfSGxXn86Mbm
         LwcsJHSBrFTDcBGZHtHDoXblleUTzfpaRPAgShNxWX9EfZtHNMxqYOnLM3XeuftTSM/U
         2TmOEixClysy206m1ZBRcti4ESkhzAPXCAmQHnnW9/1lVz/mhsmb/103YRRCE0iUzBIa
         EuEQ5Oj3m/4gKKjFGBcdUW5+B48hDqs/Tjvkw6cRIkCT+rPguPyg2imVOICe60kL2pR3
         hTsQ==
X-Forwarded-Encrypted: i=1; AL+hErEk1zNM4mQWwoNe3pDJz0ABevpwFVbWczK9rlFL1I//3v2YIL96XhxO8vXw27lVGVrbFxELn08=@lists.infradead.org
X-Gm-Message-State: AB4q+uGMmBBCBVNt5QkCqqZGG64BaN0bCq87rGNEsSryToiuHCxWUp4U
	ztLilDYZ7mNgZT6gJ9rZHjU6HtqGP+f9X+9aoXtgijfq4hH6vvlzWsGmVl13rzEEfg==
X-Gm-Gg: AZFdTZd5fJI6izEzV6TgUR9qkbFkJeuxIndmOykeqbEuIye1rAa7bdxQQ/CwRm9KXiY
	BzVbE/6p1FemPNpqu1KvspXJhHhPLK88KqkGk/o3H2bYBOZy+J0XcT9BBdksi3XETG5aBVyJUNn
	tmgvAJzpL1yeOO7bOfflAqVzsaO6haYBSkQ+iQgrS2nOZ9pYHrcFWz+//txqQEBggEw5qBX3oMH
	ICOzfDhJgqE67kLWAtim+C8JrA1MnVi5oVr0WLBe07kP1XfQVIqqmlycdrUVr7TsZaaiwYdb6Ba
	ErxkMoKuygZ8Ktg2TCFmk2rl/cEmpxZBc6uMW3uP8oiodO9OyR9+lZdUT1LvQpIP1gZO5MJlwR0
	N8aWzaRZCENQtTcWBiyRQYClzaZfQT5SrkMynuKk82DvC1SxaKnfmQ9eIl4yMvrFDDKQTr0rdOT
	k4FzeStXDr1bu7H35QHycVJiqVekrm/nl6p+8IFeWxb7BI/cf7VR2CXz2Tqh1Ofj0ZVe/VRd61J
	4aj/sRDN9+AegaJqQxrIzYdWE13tR+csnVmbienRW1357M2WnIBocZb5VAYB1pIw3fsBWTfwV3Z
	ZzuBv669FqIR11KLoV8enNEVIl5b5ri3HXoMD7zu+B7WmucYZVxJXCWpN/lRD3b59TrGbWXIojT
	JWth+Dio/M2iPzdgyGUgIM9xQH3Fep4GnKJ3wvBoe2G3U13Cff/7mxWK6JZPdY02upYSxESCCL5
	8QUfs8W+Pitryo/juPBCOX01GU3Q8kLNXVnKxrBYJBbSNNSPySdH85BNffTBGbZGu1RyktiR01h
	BlRngXMLeczhL5Khxq7Sxw1vcwSd6Q5bBup8WIjSVdA7sqVvjlfXvuPtYgW1fCgACk2KZYVH3RG
	Uw5O2LNegNmuazFf2HStMrAurYk6nUxB2HMTNuhj+6g1SaqziBd4sS4=
X-Received: by 2002:a17:907:2d22:b0:c55:678c:5cf0 with SMTP id a640c23a62f3a-c59ea80202emr378338266b.13.1798028477788;
        Wed, 23 Dec 2026 04:21:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:17 -0800 (PST)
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
Subject: [PATCH ath-next 1/7] wifi: ath11k: report radar hits during a channel switch
Date: Wed, 23 Dec 2026 13:21:09 +0100
Message-ID: <42276d3aae2720433916c90b4ac5980cee67d737.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042119_675030_B9034513 
X-CRM114-Status: GOOD (  20.87  )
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

The firmware can report radar while mac80211 switches the channel context
of an AP: on the old channel until the vdev is restarted, on the new one
from then on. ath11k passes the hit to ieee80211_radar_detected() without
a context, which marks every context the driver knows, except those that
replace another one. During the switch only the old context is marked. It
is freed before the work that handles the mark gets the wiphy mutex.

A hit on the new channel is then lost, and the AP keeps transmitting on a
channel with radar. A hit on the old channel is lost as well, and the
channel stays available although it has to be left alone for 30 minutes.

Handle the event in a wiphy work, which runs after the switch. Find the
context by the frequency in the event and report the hit for this context
only. If the frequency belongs to the channel that was left, mark that
channel unavailable. If the channel is not known, report every context as
before.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h | 13 ++++
 drivers/net/wireless/ath/ath11k/mac.c  | 85 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/mac.h  |  1 +
 drivers/net/wireless/ath/ath11k/wmi.c  |  2 +-
 4 files changed, 100 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..52326c9db6aac 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -790,6 +790,19 @@ struct ath11k {
 	struct ath11k_spectral spectral;
 #endif
 	bool dfs_block_radar_events;
+
+	/* Radar hits wait here for the wiphy mutex, so that a channel switch
+	 * in progress is over when they are reported.
+	 */
+	struct wiphy_work radar_work;
+	/* protected by data_lock, 0 when the channel is not known */
+	u32 radar_freq;
+	bool radar_pending;
+	/* The channel that a switch left while a radar hit was waiting,
+	 * protected by the wiphy mutex.
+	 */
+	struct cfg80211_chan_def prev_chandef;
+
 	struct ath11k_thermal thermal;
 	u32 vdev_id_11d_scan;
 	struct completion completed_11d_scan;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..524dcbbddd7a9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6807,6 +6807,9 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 
 	synchronize_rcu();
 
+	wiphy_work_cancel(hw->wiphy, &ar->radar_work);
+	ar->radar_pending = false;
+
 	atomic_set(&ar->num_pending_mgmt_tx, 0);
 }
 
@@ -7783,6 +7786,76 @@ ath11k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	arg->next_vif++;
 }
 
+static bool ath11k_mac_chandef_has_freq(const struct cfg80211_chan_def *def,
+					u32 freq)
+{
+	int half_width = cfg80211_chandef_get_width(def) / 2;
+
+	if (!def->chan)
+		return false;
+
+	if (def->width == NL80211_CHAN_WIDTH_80P80)
+		half_width = 40;
+
+	return abs((int)freq - (int)def->center_freq1) < half_width ||
+	       (def->center_freq2 &&
+		abs((int)freq - (int)def->center_freq2) < half_width);
+}
+
+struct ath11k_mac_radar_arg {
+	u32 freq;
+	struct ieee80211_chanctx_conf *ctx;
+};
+
+static void ath11k_mac_radar_iter(struct ieee80211_hw *hw,
+				  struct ieee80211_chanctx_conf *ctx,
+				  void *data)
+{
+	struct ath11k_mac_radar_arg *arg = data;
+
+	if (ath11k_mac_chandef_has_freq(&ctx->def, arg->freq))
+		arg->ctx = ctx;
+}
+
+static void ath11k_mac_radar_work(struct wiphy *wiphy, struct wiphy_work *work)
+{
+	struct ath11k *ar = container_of(work, struct ath11k, radar_work);
+	struct ath11k_mac_radar_arg arg = {};
+	struct cfg80211_chan_def prev;
+
+	spin_lock_bh(&ar->data_lock);
+	arg.freq = ar->radar_freq;
+	ar->radar_pending = false;
+	spin_unlock_bh(&ar->data_lock);
+
+	ieee80211_iter_chan_contexts_mtx(ar->hw, ath11k_mac_radar_iter, &arg);
+
+	prev = ar->prev_chandef;
+	ar->prev_chandef.chan = NULL;
+
+	if (!arg.ctx && prev.chan &&
+	    (!arg.freq || ath11k_mac_chandef_has_freq(&prev, arg.freq))) {
+		cfg80211_radar_event(wiphy, &prev, GFP_KERNEL);
+		if (arg.freq)
+			return;
+	}
+
+	ieee80211_radar_detected(ar->hw, arg.ctx);
+}
+
+void ath11k_mac_radar_detected(struct ath11k *ar, u32 freq)
+{
+	spin_lock_bh(&ar->data_lock);
+	/* The work reports one channel. After hits on two, report all. */
+	if (ar->radar_pending && ar->radar_freq != freq)
+		freq = 0;
+	ar->radar_freq = freq;
+	ar->radar_pending = true;
+	spin_unlock_bh(&ar->data_lock);
+
+	wiphy_work_queue(ar->hw->wiphy, &ar->radar_work);
+}
+
 static void
 ath11k_mac_update_vif_chan(struct ath11k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
@@ -8568,8 +8641,19 @@ ath11k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC,
 		   "chanctx switch n_vifs %d mode %d\n",
 		   n_vifs, mode);
+	if (n_vifs)
+		ar->prev_chandef = vifs[0].old_ctx->def;
+
 	ath11k_mac_update_vif_chan(ar, vifs, n_vifs);
 
+	/* A hit on the old channel is reported before the answer to the
+	 * restart, so none can follow.
+	 */
+	spin_lock_bh(&ar->data_lock);
+	if (!ar->radar_pending)
+		ar->prev_chandef.chan = NULL;
+	spin_unlock_bh(&ar->data_lock);
+
 	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
@@ -10828,6 +10912,7 @@ int ath11k_mac_allocate(struct ath11k_base *ab)
 		INIT_WORK(&ar->channel_update_work, ath11k_regd_update_chan_list_work);
 		INIT_LIST_HEAD(&ar->channel_update_queue);
 		INIT_WORK(&ar->regd_update_work, ath11k_regd_update_work);
+		wiphy_work_init(&ar->radar_work, ath11k_mac_radar_work);
 
 		INIT_WORK(&ar->wmi_mgmt_tx_work, ath11k_mgmt_over_wmi_tx_work);
 		skb_queue_head_init(&ar->wmi_mgmt_tx_queue);
diff --git a/drivers/net/wireless/ath/ath11k/mac.h b/drivers/net/wireless/ath/ath11k/mac.h
index 127cb476b44b7..85ee431c03921 100644
--- a/drivers/net/wireless/ath/ath11k/mac.h
+++ b/drivers/net/wireless/ath/ath11k/mac.h
@@ -169,6 +169,7 @@ enum nl80211_he_ru_alloc ath11k_mac_phy_he_ru_to_nl80211_he_ru_alloc(u16 ru_phy)
 enum nl80211_he_ru_alloc ath11k_mac_he_ru_tones_to_nl80211_he_ru_alloc(u16 ru_tones);
 enum ath11k_supported_bw ath11k_mac_mac80211_bw_to_ath11k_bw(enum rate_info_bw bw);
 enum hal_encrypt_type ath11k_dp_tx_get_encrypt_type(u32 cipher);
+void ath11k_mac_radar_detected(struct ath11k *ar, u32 freq);
 void ath11k_mac_handle_beacon(struct ath11k *ar, struct sk_buff *skb);
 void ath11k_mac_handle_beacon_miss(struct ath11k *ar, u32 vdev_id);
 void ath11k_mac_bcn_tx_event(struct ath11k_vif *arvif);
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..d21d75d034249 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8492,7 +8492,7 @@ ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff
 	if (ar->dfs_block_radar_events)
 		ath11k_info(ab, "DFS Radar detected, but ignored as requested\n");
 	else
-		ieee80211_radar_detected(ar->hw, NULL);
+		ath11k_mac_radar_detected(ar, ev->chan_freq);
 
 exit:
 	rcu_read_unlock();
-- 
2.53.0


