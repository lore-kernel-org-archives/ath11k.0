Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACC7606A6B5
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BYfPlW5M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=j5UHRQg3;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Wn3MggMy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=; b=BYfPlW5MG01/dE
	8atXtX5grib/RJU7Mz7sygh4fKacTzTlHif9Wgc5yLZlHlZDg5+m8RsxMaOw7F7Um+bkR7YgG/gou
	5kWzbaz0PXjCvPXUd2GSZoH55tAtNaidNmkGVGj1IMHUp5OdEfsi1VQeeiDfGVwZuIVcEFq280x8r
	FvJ+SxlHI1Z8ij11PTcg+EzOIMOjC1bsHZrl3kyZCTTlrYaaQL105660wD8MouNOrd729RQByEa4p
	fbamS+xnTDRa0MjS7MOESeFMVI/MREECm2Oa6s+mKapTBv1VHPEooZNDcquu+vs8yMXfOlQNvXeJ0
	JMIkH6VEIUpcRGXMKKrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMl-0000000DTdg-47NQ;
	Wed, 23 Dec 2026 13:26:52 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMj-0000000DTVe-3ms7
	for ath11k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=; b=j5UHRQg3Aeaod848jKaBD24+Q+
	hrzPF7YzXyj4qGpyLipmYhUnj8GpxbcOAsj9+Aqnav2iu3lS4DG1vRsKSwGJeeFbHyfHhfXb5OF5Y
	i4kXWj+Dj28R3qv5Mjtzcd+CUrcT3dQxFjq0eTqDtdgJVWTtermoyA7/G99H0TCf2dYL7ZpGcUSaQ
	ntQCPi8fMV7EZwEBgz9SLlj1qbYo8VjtKvrPx05bu5HJnr8pxyfkoJudoua6F6/CGoTPpuiZ3Godm
	rU8wWoyfPnxwK1JUt3pa0ZHo/8hPJVQzQgctQhakfMH1SKdfGvFJ3vxIZ9w3bbI4tp3UhntfYmZM/
	EavfW0+A==;
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMf-0000000CHhz-49lH
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:48 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5678b92ac1so271235466b.0
        for <ath11k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032404; x=1798637204; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=;
        b=Wn3MggMy/Xz80jrXivxUaJpObL6gGDekwYkxgRr+ru6RqKc4U4yf364dadcGkspDqB
         ZE/hXJr9ENw4XCs4wUvVYpDqeO5uv6h8gzkAy38v4hUUhHZsz7kvjg5QXQxKpS1mMMhS
         b899PcFPeb/UrDkBDn3HgwWll/ixQ3hhVkz2DeA1dOe3lN18UwcV35jxd5+l9tMPQ7WB
         LQsspdTo+Yjroqpr2MOfREIGmluskIHDxf1J1Xc3qBWvxrW1a5RFauNWx+EP0IQKRZWx
         ZiKPAdZHWfuZEqxWy73O50jCsk8KBKzcWYrVKqF/v5MDC21IoLTg/DDDbv9ZmXVS80N8
         /Byg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032404; x=1798637204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=;
        b=CTM5104Pr0K0XtMMhchwfVn/jCnaCaUye/OeOHg4CteiChx/TBGaLHrsMX74Kox/4r
         HERN0Gp1PHLloAoEmY73dGU9FBPz3mxQEurUXGvL6vpuzZvR4+e5xSUzJkXElHKhJb+r
         FU6WgiZtGmzWKz7m50NXNVmirasAhIs/oTDfTQ2GyGojs+P9JnIwZiMab3fNeRYzjv/3
         vuOd037iblrTBIVoswqIba+Lz63xTue/7i1Cdt9WYiEnSDf2yLhdYigV8bonb+HGymf+
         pFVWMR/khW5zfqjdU/SVou1wJMXKjF9g5snkRAAa3FmmqL2qOckeb8qj9CIGCY1Cp8v6
         NBqA==
X-Forwarded-Encrypted: i=1; AL+hErHA8NQs7wMBsojOeq6KlAyrIVVqYNdG2mo+03RFSwuwZF+dVwcCSfkLIdIbcmCESWPoYhuGVHc=@lists.infradead.org
X-Gm-Message-State: AB4q+uEev76/GOp5G1DFAnUpZpSZZGL/dLzoJebzWmSzqhDqS3WTrHfS
	qVHZeQOmXRlbgH+k9uvspzw2bqwi7V0xVPz3JO0RkEcAjDSnURBfP/atcZfomsStXg==
X-Gm-Gg: AZFdTZcpFyJ+6icJ0B9mpOmTTfQfWSLY4n5fjfuIv6juWaKcWmwNDcfY96sIUbLOpSz
	uyq4e9l9A6+50wtZvm4Mjbo8qnqm6a0gim/z+ZEOGscpwIAGQC2A1cuSBB9+/uPdTDqS5jjWtFo
	HIdr+OwXhZb9zHEju6YamP/26tonVrYLXz1eICfIcee3O+EP5URMALCMO0v+sUZfqM3M1r9jxn2
	xsW0GeES+SCWFO7fCeMrS/vIC+6e1+PIo6ypm80bXIjipuKc5QaC7n5r/2EWNixn9dajGtovuA4
	KsenBQ+dP9/ARd0QaO+iCJy+9hUQqPgk/529wMqTrGG6PJfD6OAaArGDnzpzxr0ky0nYqCKs9MI
	2iCipv9LBdR+u4w0exOwbvyltbs1S+TJ8itn/BjylJCk7vyz9qUXrPK5Zh7EJSlKqiN42XOgkeD
	uz0HXOKtxEYcQLCBt0B9Sa0AddVVIewyPwfnGTYmy3huRN2jp9+0sZg+09y6T3HcS3NW/AnbXzy
	pNMnTrPTzEwOTOG6X5FZ5B+z2G1kDRT7kA0xVxbj6EwyHfcn4xUC3P3C2SQHULN0sXoQ753S+x7
	jThGefXCcp0AGiL9gzGCxnqGfsYdPE5g4nkfCvRnF7nVI6RTscrWOhls5tH7yqyvBfFPlj5AECO
	D8E+3b5XtTYJfogu24l32rrmWPKIOrD9mJuG+bMthm1ZO4nmj8s9TjCavyvRx3mTm0I+Jt4L3SL
	njGG/eZ7WKKt/4TCbLv9Q/8ZbC0NFsJSRYt6nzvvN46O6Bfcm1V+krqSOCsO91L+wYEwbeUY9c2
	cy+OgqE7eOleXVJhY/lA2wORGBz8+uzrAcyWUX8MoTU0B+onQ/y76KekXv1KUPr0xAhb/GrWF0U
	glSlIOcZ4IxaUm4ByjeAD2o7qOo8YXNm5A==
X-Received: by 2002:a17:907:94cd:b0:c59:9e88:5d93 with SMTP id a640c23a62f3a-c59ea961fbfmr398572266b.48.1798032404290;
        Wed, 23 Dec 2026 05:26:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 07/14] wifi: ath11k: clear a station's peer before mac80211's grace period
Date: Wed, 23 Dec 2026 14:26:26 +0100
Message-ID: <4b32e646f1cb7c2c8b402ec456552f1ffa6e5aeb.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132646_689450_E99FABB1 
X-CRM114-Status: GOOD (  14.67  )
X-Spam-Score: -0.2 (/)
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

The RX and TX completion paths and the WMI peer power save event look up
the peer under base_lock, take peer->sta and use it after dropping the
lock, in softirq context or under rcu_read_lock(). mac80211 waits for a
grace period after it unhashes a station, but calls drv_sta_state() for
NONE -> NOTEXIST only after that, and frees the station as soon as the
call returns. ath11k deletes the peer inside that call, so a CPU that
read peer->sta just before the peer went away can still pass the station
to mac80211 after it has been freed.

Clear peer->sta under base_lock in the sta_pre_rcu_remove callback,
which mac80211 calls before that grace period. A reader that took the
station before is in a section the grace period waits for, and a reader
after finds none, which each of them handles. Look the peer up by vdev
and address: a band change takes it out of the hash tables while the
station still uses it.

The fallback in sta_state that frees a host peer entry left by a failed
delete can no longer compare peer->sta and goes by vdev and address
alone, which only one peer can have.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..87c9c596a1673 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9948,6 +9948,22 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	return ret;
 }
 
+static void ath11k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
+					     struct ieee80211_vif *vif,
+					     struct ieee80211_sta *sta)
+{
+	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
+	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+
+	spin_lock_bh(&ab->base_lock);
+	peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
+	if (peer)
+		peer->sta = NULL;
+	spin_unlock_bh(&ab->base_lock);
+}
+
 static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				   struct ieee80211_vif *vif,
 				   struct ieee80211_sta *sta,
@@ -9993,11 +10009,10 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		mutex_lock(&ar->ab->tbl_mtx_lock);
 		spin_lock_bh(&ar->ab->base_lock);
 		peer = ath11k_peer_find(ar->ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta) {
+		if (peer) {
 			ath11k_warn(ar->ab, "Found peer entry %pM n vdev %i after it was supposedly removed\n",
 				    vif->addr, arvif->vdev_id);
 			ath11k_peer_rhash_delete(ar->ab, peer);
-			peer->sta = NULL;
 			list_del(&peer->list);
 			kfree(peer);
 			ar->num_peers--;
@@ -10104,6 +10119,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_key                        = ath11k_mac_op_set_key,
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
+	.sta_pre_rcu_remove		= ath11k_mac_op_sta_pre_rcu_remove,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
-- 
2.53.0


