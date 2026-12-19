Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A55606A32F
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 06:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zc6e3rFg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nQAJBOg3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=; b=zc6e3rFgWcfo+x
	RFs/5BWu/UByLDC1KVNXyrAZtKNXOiJFxfrGQtG5ddaa8mpNqwSTbwTYEJ+WHTw+yStvOPCntBi7d
	P6ReXzmd9/SkStZVF6XsTqPUdqHaaYrOlkmvhfr94Qy/tyWH51K/3mFD9AWCLkMZm2WTo6kgefvmC
	SnYMNLXPPm2D4+dzZOV/woEGjNKjHgygxaxUfrJO3MzKHUZL/TBkGBavj3BAxi1I/LMC2mBZ/mViN
	Ry0jlXDE1d0h/F95vRV7AzM91mh2MbW39PIJ7JgewTXfDTFyr3E6jEPhUWF3rqGO/gwg2BqfCRCUU
	Nob0mqy5qTt/GTNdJzYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenVO-000000049A0-2mch;
	Sat, 19 Dec 2026 06:01:20 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUO-000000048L1-1P3r
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:24 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c598e30a5a8so118909466b.2
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660015; x=1798264815; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=;
        b=nQAJBOg31A+bP6dMyWNs0nB+gJHk/+Nhip4T3SK5rcKHlblasOYn0UIGghxfQ3NR9g
         j0nZ4dFIeYBy6YFMJws6C4IotqP8Bg1gHDzKzbRgWuHKb1K8G/ZZX7lAuAWmobntgMwx
         sq1NoqlDHt9wU6U6sJsy23wJ2Z805rmxCy5RGdgzQ2bX1a9tKdXAo3+EBL/18G4wbyc+
         B/3Fje0xY2Fmwu2mac9/mavWswDplQ6FolnOJkrr+fEoeV8fTwKNLvuzhJEbOU2m6Fja
         pwg2Xv5sJpbqj7IUt14bVIBknL3OVqpEUxnlT5LqJJTkbb26eAqOd2ZiOMUq1V2aSwpg
         EsPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660015; x=1798264815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=;
        b=1AXooJZ2e6sVfPBXX5BfOITbh2LsvOutlSmSL40XdLMeIx/wSkC6PYcC8RRcf2S5jJ
         VU0pjxaZlX96hKeatFEC6WRgPoTbhQdOqio+9fgoGOgKvJpQzJzeGfTznvB+44pIn5Kn
         dJuD1kMk87Ym4dGJYo8fRDro4+XaqCkCM286S/8pHHWaQKfWJv+pcPOndeoaLJVObL+4
         D9tDbaDrSaEFqh+g8bQ2EV/l+hV34URz5YNb/kpfGEScRw5M5i5az7uyDDlS4zSNlzAG
         Lmb9h+4dijXb2YqWOkGBaCl1FN9m59Ret0nfCeKGv80OZUVRDezIuCZEwS10Y2N3zSEQ
         cwGw==
X-Gm-Message-State: AB4q+uGu6lQmFBZ0EAc8QL/TswGo9Ex6svK7PQGh1tmYDZvhWxctADrK
	AGP2K7jpLJbIfgEp3cCl7v018oanFrfJqOjn0qztwY9O7xpzGYbhtsTONJQWjN7CRQ==
X-Gm-Gg: AZFdTZcuuPmx3/xfP1f+FBytoOxgUGrPKv6Apo9/6dQJfAE4fDfP4Aza5uGE6z4Nlas
	XTmMKvnoOSeoaWbkfNlYyd69QkffLprEQ0oo3uenfNyoMexhKerT410yCyoqCivqfoL9wKF0V/A
	HgWMshCDQuWVvWAfQS1OgO0fR1elcMHXVGvjMevLxkIclPJZUM1PaGnn7lvSa5yFlXnseDZk5kR
	Xnw+tZ/+j9IhEapKfikjm+0vEqbYWL9Hc2qyAMRb24DwLb+ad+XBDGf8D1lX5t8tWFlgYaOcx7Q
	KswQdkV5EbTjtaOtmAz3fRHL1JJA7Hy937uyartJYXZGnNoe7tjpFziwCMDvE4obJzYOlY+ws3j
	qIgupG8nJhyZhNdwJ84R/lnvtfi1mLEMG4bqP+NHO9TD05w4aIVodGDI6bWG8D8/qV/HnWvbr2O
	KyDMhdCusJtJsaB1eoeY4UvGGfKgWY0Gw08smTcLQQMXMGWS02IS/NqXLkFMk5ekfwrKrejQbHL
	RzxbX3XCHilMjW/r1I3VcC8SA1jzLCVV2gRkSOiWFsqRUAdAIQ8IuAAI4QKNs6BamrbElyuVsSj
	XHQQM3fkqtSkudpeimaTJLdVGe+DBH2FfNC1djYq6c3M0t5bthJfbI7QYa77JZqfEbC1vctTqOF
	bikY3MbaZnl5b55t/30EQAv6/VSa4tDntWpl6/j112y3FUzbREuA1bIQEyQnZUpdyXCLMMzMk/K
	WQzTHSPoHs8MEtJIsO8lZqXEC+WVQDxGvP3+PyVyErQTp0fkSVMzkHi9KvoSJwTIv8Gj4fgbKTK
	1tRhWTqNLG1swZxS8QF/KrRaBPyIPgNmeKF847vGGHWRpaqfFD+Jnj3p3CaFenvxz0MDalXfPMY
	3mQQy9lHDv1SjJkJlKBIc6e379XjN3DlRA==
X-Received: by 2002:a17:907:9443:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c599c655826mr30041866b.16.1797660014629;
        Fri, 18 Dec 2026 22:00:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:14 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 08/15] wifi: ath11k: do not fail a station state change down the list
Date: Sat, 19 Dec 2026 06:59:49 +0100
Message-ID: <20261219055956.3803827-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220019_138351_99E596C6 
X-CRM114-Status: GOOD (  25.45  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 moves a station down its states whatever the driver returns,
and it warns when the driver fails such a change ("Driver is not allowed
to fail if the sta_state is transitioning down the list", and
WARN_ON_ONCE() in __sta_info_destroy_part2()). ath11k_mac_op_sta_state()
returns the error of the peer delete for NONE to NOTEXIST and of the
disassociation for ASSOC to AUTH. These fail whenever the firmware does
not answer, for example with -ESHUTDOWN from the WMI layer while the
firmware is down for a recovery, or after the WMI timeouts of a crashed
firmware that is not being recovered, so a station that leaves then
triggers the warnings.

Both branches tear down the host's state for the station whatever the
firmware returns, except for two early returns. On a vdev_start_delay
device, ath11k_mac_station_remove() returns before it frees the rx tid
queues, deletes the peer and frees the station's stats when the early
vdev stop fails; mac80211 frees the station all the same, so these leak.
ath11k_station_disassoc() returns before it clears the peer's keys when
the RTS/CTS protection update fails. Log both failures and go on, and
return 0 for a change down the list; the warnings still say what the
firmware failed.

The firmware needs the BSS peer to handle a vdev stop, as found in
commit b4a0f54156ac ("ath11k: move peer delete after vdev stop of
station for QCA6390 and WCN6855"). When the early vdev stop fails while
the firmware is up, keep that order: delete the peer after the vdev stop
that ath11k_mac_op_unassign_vif_chanctx() sends, through
ath11k_peer_delete(), and keep it until then without the station that
mac80211 frees. If that vdev stop or the delete fails, drop the host's
entry for the peer as ath11k_mac_op_sta_state() does for a peer that
failed to go.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: with the firmware up, delete the peer after the vdev stop when the
    early stop failed; drop the duplicate warning (Sashiko). A failed
    deferred delete drops the host's peer entry.

 drivers/net/wireless/ath/ath11k/core.h |   3 +
 drivers/net/wireless/ath/ath11k/mac.c  | 103 +++++++++++++++++++++----
 2 files changed, 92 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 2f7fd664346e5..6fdffaaea95a4 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -416,6 +416,9 @@ struct ath11k_vif {
 	struct ath11k_rekey_data rekey_data;
 	u32 num_stations;
 	bool reinstall_group_keys;
+	/* BSS peer whose firmware delete waits for the next vdev stop */
+	u8 deferred_peer_addr[ETH_ALEN];
+	bool deferred_peer_delete;
 
 	struct ath11k_reg_tpc_power_info reg_tpc_info;
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 4b19d6b0a24f2..4e630a19f3ff9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4979,9 +4979,8 @@ static int ath11k_station_disassoc(struct ath11k *ar,
 
 	if (!sta->wme) {
 		arvif->num_legacy_stations--;
-		ret = ath11k_recalc_rtscts_prot(arvif);
-		if (ret)
-			return ret;
+		/* warns on failure; the keys are cleared in any case */
+		ath11k_recalc_rtscts_prot(arvif);
 	}
 
 	ret = ath11k_clear_peer_keys(arvif, sta->addr);
@@ -7984,6 +7983,54 @@ static int ath11k_mac_start_vdev_delay(struct ieee80211_hw *hw,
 	return 0;
 }
 
+/* Delete the BSS peer that ath11k_mac_station_remove() left for after the
+ * vdev stop, if the vdev did stop.
+ */
+static void ath11k_mac_deferred_peer_delete(struct ath11k_vif *arvif,
+					    bool vdev_stopped)
+{
+	u8 *addr = arvif->deferred_peer_addr;
+	struct ath11k *ar = arvif->ar;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (!arvif->deferred_peer_delete)
+		return;
+
+	arvif->deferred_peer_delete = false;
+
+	if (!vdev_stopped) {
+		ath11k_warn(ab, "vdev %i not stopped, peer %pM not deleted\n",
+			    arvif->vdev_id, addr);
+	} else {
+		ret = ath11k_peer_delete(ar, arvif->vdev_id, addr);
+		if (!ret)
+			return;
+
+		ath11k_warn(ab, "failed to delete peer %pM after vdev %i stop: %d\n",
+			    addr, arvif->vdev_id, ret);
+	}
+
+	/*
+	 * The station is gone: drop what the host keeps of its peer, as
+	 * ath11k_mac_op_sta_state() does for a peer that failed to go.
+	 */
+	mutex_lock(&ab->tbl_mtx_lock);
+	spin_lock_bh(&ab->base_lock);
+	peer = ath11k_peer_find(ab, arvif->vdev_id, addr);
+	if (peer) {
+		ath11k_peer_rhash_delete(ab, peer);
+		list_del(&peer->list);
+		kfree(peer);
+		ar->num_peers--;
+	}
+	spin_unlock_bh(&ab->base_lock);
+	mutex_unlock(&ab->tbl_mtx_lock);
+}
+
 static int ath11k_mac_stop_vdev_early(struct ieee80211_hw *hw,
 				      struct ieee80211_vif *vif)
 {
@@ -8530,6 +8577,7 @@ ath11k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		return;
 	}
 
+	ret = 0;
 	if (arvif->is_started) {
 		ret = ath11k_mac_vdev_stop(arvif);
 		if (ret)
@@ -8539,6 +8587,8 @@ ath11k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		arvif->is_started = false;
 	}
 
+	ath11k_mac_deferred_peer_delete(arvif, !ret);
+
 	if (ab->hw_params.vdev_start_delay &&
 	    arvif->vdev_type == WMI_VDEV_TYPE_MONITOR)
 		ath11k_wmi_vdev_down(ar, arvif->vdev_id);
@@ -9908,27 +9958,44 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	int ret;
+	struct ath11k_peer *peer;
+	int ret = 0;
 
 	if (ab->hw_params.vdev_start_delay &&
 	    arvif->is_started &&
 	    arvif->vdev_type != WMI_VDEV_TYPE_AP) {
 		ret = ath11k_mac_stop_vdev_early(ar->hw, vif);
-		if (ret) {
+		if (ret)
 			ath11k_warn(ab, "failed to do early vdev stop: %d\n", ret);
-			return ret;
-		}
 	}
 
 	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
 
-	ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
-	if (ret)
-		ath11k_warn(ab, "Failed to delete peer: %pM for VDEV: %d\n",
-			    sta->addr, arvif->vdev_id);
-	else
-		ath11k_dbg(ab, ATH11K_DBG_MAC, "Removed peer: %pM for VDEV: %d\n",
-			   sta->addr, arvif->vdev_id);
+	/*
+	 * The firmware needs the BSS peer to handle a vdev stop. If the early
+	 * stop failed while the firmware is up, the peer is deleted after the
+	 * stop in ath11k_mac_op_unassign_vif_chanctx(). Until then it stays
+	 * without the station, which mac80211 frees once this returns. A
+	 * firmware that is down has no peers left to delete.
+	 */
+	if (ret && ret != -ESHUTDOWN) {
+		ether_addr_copy(arvif->deferred_peer_addr, sta->addr);
+		arvif->deferred_peer_delete = true;
+
+		spin_lock_bh(&ab->base_lock);
+		peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
+		if (peer && peer->sta == sta)
+			peer->sta = NULL;
+		spin_unlock_bh(&ab->base_lock);
+	} else {
+		ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
+		if (ret)
+			ath11k_warn(ab, "Failed to delete peer: %pM for VDEV: %d\n",
+				    sta->addr, arvif->vdev_id);
+		else
+			ath11k_dbg(ab, ATH11K_DBG_MAC, "Removed peer: %pM for VDEV: %d\n",
+				   sta->addr, arvif->vdev_id);
+	}
 
 	ath11k_mac_dec_num_stations(arvif, sta);
 	ath11k_mac_station_cleanup(sta);
@@ -10071,6 +10138,14 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				    sta->addr);
 	}
 
+	/*
+	 * mac80211 moves the station down whatever is returned, and warns
+	 * if the driver fails such a change. The host side is torn down above
+	 * in any case, and the warning says what the firmware failed.
+	 */
+	if (new_state < old_state)
+		ret = 0;
+
 	mutex_unlock(&ar->conf_mutex);
 	return ret;
 }
-- 
2.53.0


