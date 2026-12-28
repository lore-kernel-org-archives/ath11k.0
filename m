Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41E5606A6B3
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qPx6lhY3;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pa7c86Q7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=; b=qPx6lhY32jSPbS
	lHJ2Ad2b6Ct3biUZ6t/rylq7WUNSdQz2bvCyG0ztd2VsSlaadawEkk1sw9dXgceKY9sStOzxWpuVs
	GznZG8PxQC/kCwsIZV9yIQU+zlDCjmRUgeJ3MX880+Ffx4sZ/sLL4tf1K84vxjtg+kHVfz3XPshix
	4ZI4TVtNM9X0OsTY3lN/jhmDQdos3gcW5PQaFAhNQwpZcfvzYaayynlnVbWjbrOwxMTyM0PEDGALh
	uNseO85zLJApy0y4n4huQ2PKRFIngxeEU7G4yrmwbBqvaQ8GpqupNDiOuUIXqCykjAWLldveHPQWS
	d5n2tuyp49SAUcOBPJ7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZm-00000002JXS-1Z8t;
	Mon, 28 Dec 2026 13:15:46 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZh-00000002JKy-1ELe
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:42 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so6352789a12.2
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463739; x=1799068539; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
        b=pa7c86Q7sHs6r/p+Zk9BwLDhh+u8BuZ9TAqhhL8j2a4ntFNR1pLZjWOxs7IY0+sM1E
         Z7GFj+bb1A5a+zpGtaHxL7lIrDE5JAa/KZ5iKKggNVvzULiDsyzFb5ZnUPIpr1SOipCx
         7OOYHkyhCYNyRVdqz1QO1Pmt9zLTyFOry/YJGwAbVttk8vsboXKkPOTALAm2K/JORq15
         zZ1peJHZEqpxGh7VwWpqSIWm8dnNDhk775nekXiRVNjAnjC0jiXegRqK3tZ94R7hHvh5
         7A+NhNvyIBOXU7/u6iRq+6Fgd1bUweFb6jvpJniMvvQ9jsi59xil3TiQvYemHSavtsbK
         ouwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463739; x=1799068539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
        b=oWt5CSyZiPeSNMLIkpd1jWQiM4u+z3yt1qTD9f0a0Esem5nD3XhZDS5JdFo1M/0uw4
         4vRV4rWfOTG8KVKZDtPZjBKVO1+F3U6ImljwZ2MW7/y7A4XKwn1f5IbA/hJxO6xMijAp
         b+cWIJLzBjHW0U9OMIxqbcZDBOSysS1c3v0uBmSNOXxG0YMaLMMy7d7VkVlYufnA9rp7
         GEFbwb4FCRjcvAEusKsVA0hawyHMJT0Ssbyorl9WBdiiN9skbxCaJuTeOqWIVP/fSybp
         q1bxxESYRTavgS87hnctikMFuAymac2MRYWaBeAKFHxmDImPeW/R+YM6nABxhl487N4n
         3tTg==
X-Forwarded-Encrypted: i=1; AL+hErHTXSFNmK4g4qQvHS6mMBSvyPcFn8AcqoBVWnAJshzni5LEqNLRM6kZ79Cd8/omzRb/oRsk3UU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGEzCnwlMXaW4n0+YOXwXOVnyEvrBg1qGfDSuebsN08BiCD2KHl
	2umpiDN6C8LaoVY9umXrXRvlrmbCj/8Ua4aBOjMCa8871vCwfU0WvP06cn00TxZGqA==
X-Gm-Gg: AZFdTZe1F0ZxBBU0BHtbFtwRK9mrH3zh5IaaCaP/dM41A5GShaZlY3UoystkxHBKjyu
	5a24YPQr1/Uo69g3ElEAGMFzhPHr6ThrGLemaYbU6YQE+2pKOVdo3dYpihJXvghiRj0TwbcDB3E
	y0inL+fsSkyEVJfH3IKxZAjZefIU1UqL7HxQdhczwQa8n1JczRn7C9mbFwWZqtDRrMHp+fEOQfM
	YFl7gRWCTvCqzLwEnd8WKo7a2UUDnkgWcHC5QsAWkmgpJissrflmzNLBz53LhqDOpxO6v2VnbCT
	s6wx7mcpyK59auyZlaQbOBc/GGQgyXdB5kfClBF645VugEO9shK9MF3OfW7tvlQhZnKe2KwgVzi
	B5Yijrml5fxJv5xDqEGE+ZkKFzPy+uWf01mDGfowZ3PMi/k9g9lNSduB84WmKSnZeVslh+9N2CP
	pRkU9h7PC4F/Faz6UDhYh/HPYF5NExVf/tgeT5W7WVE50VzEhZpgeE1ITiBEEMvvjSimZ8cTODb
	S32byD6J0pKUUt30TDgrmAzrZTtr5W7jXQ0YVePetEoQV0pLBN6CLzC7qVpB41u6mnCYkSLSGSf
	e81hkDJVN/+qEOmvLCZjAgfqS/hOLytQtI5JQj5N3tRQEuNR/dtC30+f3JV/LPVd12DwyONobHf
	a7vFmVfMXy938n27vNmizdbYF0MkdOeTEVw9AlwvSW4rTjTVe2pNbMgJGJWo+rFt23ZJ/s21Qfb
	erUnoFPRs8zNzaDn18JWp8F1BMnDxSlSNSXzBLgQaLxZSYvRZgP5gSZOPcsyNB/l0ZrNou0Bmd6
	tUb+3kPD5nyH7FlANYFgV6o/Hz5ZgFKYubSMhMMIVd52qDHa26aEVBJETRadAHcz7ZFAmM3TgHd
	YvTlko0fjkT9eJjGwZGndMHHHHqtIPi5eHyLj3hD1f61SWeVbh5JSnw1HFneqXI=
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr1191046766b.41.1798463739300;
        Mon, 28 Dec 2026 05:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 06/12] wifi: ath12k: keep the rate mask over a restart
Date: Mon, 28 Dec 2026 14:15:26 +0100
Message-ID: <c3ce4ce4fd0ec81761172135c45b337735831741.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051541_389917_63EAE753 
X-CRM114-Status: GOOD (  14.11  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

User space can restrict the TX rates of an interface ("iw dev <dev> set
bitrates ..."). mac80211 passes the mask on once, when it is set. After
a firmware restart it adds the interface again and does not repeat the
mask, and ath12k resets its own copy to all rates when the interface is
added. The restriction is gone, while mac80211 still holds the mask.

Keep the mask in the interface data and apply it again once the
interfaces and their stations are back.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h |  7 +++++++
 drivers/net/wireless/ath/ath12k/mac.c  | 13 ++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..cdb464b91dc86 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -367,6 +367,13 @@ struct ath12k_link_vif {
 };
 
 struct ath12k_vif {
+	/*
+	 * Set by user space and not repeated by mac80211 after a restart, must
+	 * be first.
+	 */
+	struct cfg80211_bitrate_mask user_bitrate_mask;
+	bool has_user_bitrate_mask;
+
 	struct ath12k_dp_vif dp_vif;
 
 	enum wmi_vdev_type vdev_type;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e74f8437e36a7..5f5b77f07d997 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11098,7 +11098,10 @@ int ath12k_mac_op_add_interface(struct ieee80211_hw *hw,
 
 	lockdep_assert_wiphy(hw->wiphy);
 
-	memset(ahvif, 0, sizeof(*ahvif));
+	if (ah->state == ATH12K_HW_STATE_RESTARTED)
+		memset_after(ahvif, 0, has_user_bitrate_mask);
+	else
+		memset(ahvif, 0, sizeof(*ahvif));
 
 	ahvif->ah = ah;
 	ahvif->vif = vif;
@@ -13767,6 +13770,9 @@ ath12k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to set rate params on vdev %i: %d\n",
 			    arvif->vdev_id, ret);
+	} else {
+		ahvif->user_bitrate_mask = *mask;
+		ahvif->has_user_bitrate_mask = true;
 	}
 
 out:
@@ -13833,6 +13839,11 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
 			ahvif = arvif->ahvif;
+
+			if (arvif == &ahvif->deflink && ahvif->has_user_bitrate_mask)
+				ath12k_mac_op_set_bitrate_mask(hw, ahvif->vif,
+							       &ahvif->user_bitrate_mask);
+
 			ath12k_dbg(ab, ATH12K_DBG_BOOT,
 				   "reconfig cipher %d up %d vdev type %d\n",
 				   ahvif->dp_vif.key_cipher,
-- 
2.53.0


