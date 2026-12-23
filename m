Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9932606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nn3mEcfk;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ri946z4A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s14/xjR0U8Yoaoty+w6O+Zb2MDNhSKff2oYT80oRYX8=; b=nn3mEcfkI8Wfq8
	3YuYc28KBf9OpA1xE4rj54pDx2ph7u0x/KfikfFUFD7cMg8mXBWrvUTHAhkr+Runnamep56dDlreG
	ySvAYXcZuiLXGCQvkLtvoe1RoKSBcvSkwSiALBLbX4UYRQwhx/yzAdvyuu8JU5Yg8I7Z/ebcUSpmS
	JznmHCIxztRg22L5SFYqRlkQbM7U3I0GWTDZlfbePfjX3QkN1DRVRI+pDSJyR7BDz1QwmnHDJvyRd
	xF12MkKRFUFwlgfjfXWbHpflxuzg6aPRkZOPXFAwFi4mzfvLw6Yf6clsQpa+qzi6k6Ypiv+9zepet
	vDmJzE4xfy2yz+Gra4uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG6T-0000000CdJf-1R6X;
	Wed, 23 Dec 2026 06:45:37 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG6E-0000000CdFr-0MoN
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:45:35 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso1676636a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008320; x=1798613120; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s14/xjR0U8Yoaoty+w6O+Zb2MDNhSKff2oYT80oRYX8=;
        b=Ri946z4AcO1Y18C7BLp5cfOAAbYNsen3izwnnDX2H2lhraQ2ustTsjYMmqgjchy1pP
         5ExHKioeeXFh+ZmtXy8WjRSUyMVWFkboW6ewZRRcgzwfJbNgfZ3tqKdGwsiTysx3o3L6
         XucC3tgTt9nVXv3jxgeHw0HRPEoPFiFHMvU0XQOvhOvf0775w5gzPELD75R9ymXrAnEd
         X1Mi/8STbehtPACtlLjorERfY6aSSK9PyZyu3w1zughogcuwQPo0q0GYBIoOXaKsICOO
         ifHmZw1LycE7+z1jOgpzNN3jq/jWGe/sYvUvHgZtrwFG0CnO652eI3pK6MSXR6tXMamb
         /Vuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008320; x=1798613120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s14/xjR0U8Yoaoty+w6O+Zb2MDNhSKff2oYT80oRYX8=;
        b=oYDx+N/RVXZkU7Mldo8AsT5kU0Bx/uEYBWaEuWadFSWQHcLkJ6OvhIzRST1NRlvqMU
         0vUs5N2AUCiwb+diBLMmwv+c4lO/SgGtV2nK9pMGypy/UQAnaW+JDmJoSMNcYN94KBQv
         3xHIGS5GZIjUayuj4CB2AFwSp8vUCgux44cbahsCU5X7qcLlAb7pjHDHvTDIDmMe4sau
         ny1Eu/ae6oDMRJypBFY3T7YxasNAlawR1bzGspAsyl8gRAVNdkJNGiLiYMR0tB8JW516
         yaWTPninuNiMhK7SqdVAj/+jO6tN9jso0MP6+gZETofWbbPVqDt8JZIeyBOTjfFjQFV1
         TITw==
X-Gm-Message-State: AB4q+uHJInwhXeC7Yj9CxvZzaFJLuMrAC1FwSS14HkWdHY1aTxYXQwfL
	SAyfmHHrn6eP3FMxTBu1APNC8A9DtTpMPGpKb37ayXt/8e6q1i8KpqXkphyN7kU/tOksy3Bzckh
	zXHff4NWN
X-Gm-Gg: AZFdTZdv78BApjXyz693qXuB+dkgrXUK8pSt+vFrR3HrwUkbqdO4od+Z2KIhAjplCSU
	zNLbXCksUk4KY25/4iXVz47Oa5EL519vgtJVzW3NgI59fhOQJwxudWqzTPCRq190FmPvqJ0TKFY
	f3CQn+lT0Cj/R9ynJ8C3qQC+626G/+1IjQeYotwK6Xpca7SBLLRQFu8YkevmHfa6Gj1JtrTtRmC
	Od3cPe8lMmOpkcVfPyRuzkQFYGTy+Zt/F8n7Tau450spyfLnEiWzkYdg66WJQA/ug6j80uqOTMh
	gyJ17AspF2CaZ69jDWWY/amOYHVKLVy/SIRMMZkhLli/i2FErGpnOiw1mV90ueopLADvD7zsAsD
	O8+l+cpHnuqpbG7k00GljS5uWn5yPeVNW/TZWKQ33bppNlRPjopT2iB6WOi+EsubXcCtxvsThTg
	wHF8442CHqkNo3W1X36BWCHTVMp+/B5qsoLZGVzx/P3vMSNpE83oglEs167MnBRUPbfW7y/Ri4t
	IZSd7xP/TX0wjZgnBjMRYpt3R4LEkNqoIh4jnc6//0gGEwgnNlvpDjX+yb9e09Pa7bm0j4s74WR
	eMqRpBInV1SgSr1dsqCv2FXsYoxejEZ4Ln9lfjHJDavWGxpIbVswq/xwl3WJoItR3heemMSb/ls
	Lhd/UiknBAj/1vnoBut/zTpenm5WQa4jEcjiUXdJboQjFVSRW/LE2MdzabvwR1PUYNaj9N24M/u
	1GqImaNXkWELqKFTev3P694hTQGV90Y89Iw6ggSVcRa3eI17S72pxbL84/vJBwSPInHxLpo3I69
	QlDXHOPpxKTFu7EPawzOupzvHHLpCXzzOp7vxkRf+FKqtCX4fC2aoiap1SP7N6uYvP36ixR9ThX
	3kV8/vt3qREAms5tOaQ8yqlO8jwe5Dnyyg==
X-Received: by 2002:a05:6402:1cc5:b0:6c3:5923:1e7a with SMTP id 4fb4d7f45d1cf-6d2fff907f6mr2538771a12.29.1798007905565;
        Tue, 22 Dec 2026 22:38:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 3/6] wifi: ath11k: give an Ethernet mode vdev Ethernet frames
Date: Wed, 23 Dec 2026 07:38:13 +0100
Message-ID: <2ea782ef935ac7bf1050affb7433b9e07aed6515.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224522_750995_1039AEF6 
X-CRM114-Status: GOOD (  17.57  )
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

mac80211 hands over some data frames with an 802.11 header although the
vdev is set to Ethernet encapsulation: all frames of a TKIP station, and
all frames of an interface that does not use the encapsulation offload.
In this mode the firmware sets the A-MSDU present bit in the ARP frames
it queues itself, and in the EAPOL frames that follow them, but the frame
holds a single MSDU. The receiver takes the LLC header for the address of
an A-MSDU subframe and drops the frame.

An ARP request to a station, seen on air and decrypted, and the same
request handed over with an Ethernet header:

  QoS control 0x0080  aa aa 03 00 00 00 08 06 00 01 08 00 06 04 ...
  QoS control 0x0000  aa aa 03 00 00 00 08 06 00 01 08 00 06 04 ...

With frame_mode=2 a TKIP station gets no ARP reply and has no
connection.

Turn the 802.11 header into the Ethernet one the vdev is set up for.
EAPOL without a key and software encrypted frames stay as they are.

Fixes: e7f33e0c52c0 ("ath11k: add tx hw 802.11 encapsulation offloading support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 45 +++++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 4d564cf72365b..7cd595920c198 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6514,6 +6514,45 @@ static int ath11k_mac_mgmt_tx(struct ath11k *ar, struct sk_buff *skb,
 	return 0;
 }
 
+/* On a vdev with Ethernet encapsulation the firmware marks an 802.11 frame it
+ * queues itself, such as ARP, as an A-MSDU, and the receiver drops the frame.
+ */
+static void ath11k_mac_tx_to_ethernet(struct sk_buff *skb)
+{
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
+	unsigned int hdrlen;
+	struct ethhdr eth;
+
+	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP ||
+	    !(info->control.vif->offload_flags & IEEE80211_OFFLOAD_ENCAP_ENABLED) ||
+	    !ieee80211_is_data_present(hdr->frame_control))
+		return;
+
+	/* Software encrypted, or EAPOL before there is a key */
+	if (!info->control.hw_key &&
+	    (ieee80211_has_protected(hdr->frame_control) ||
+	     info->control.flags & IEEE80211_TX_CTRL_PORT_CTRL_PROTO))
+		return;
+
+	if (ieee80211_has_a4(hdr->frame_control))
+		return;
+
+	hdrlen = ieee80211_hdrlen(hdr->frame_control);
+	if (skb_headlen(skb) < hdrlen + sizeof(rfc1042_header) + sizeof(eth.h_proto) ||
+	    !ether_addr_equal_unaligned(skb->data + hdrlen, rfc1042_header))
+		return;
+
+	ether_addr_copy(eth.h_dest, ieee80211_get_DA(hdr));
+	ether_addr_copy(eth.h_source, ieee80211_get_SA(hdr));
+
+	/* The type is where it has to be */
+	skb_pull(skb, hdrlen + sizeof(rfc1042_header) - 2 * ETH_ALEN);
+	memcpy(skb->data, &eth, 2 * ETH_ALEN);
+
+	info->flags |= IEEE80211_TX_CTL_HW_80211_ENCAP;
+}
+
 static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 			     struct ieee80211_tx_control *control,
 			     struct sk_buff *skb)
@@ -6526,10 +6565,12 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)skb->data;
 	struct ieee80211_key_conf *key = info->control.hw_key;
 	struct ath11k_sta *arsta = NULL;
-	u32 info_flags = info->flags;
 	bool is_prb_rsp;
 	int ret;
 
+	/* needs info->control, which skb_cb overlays */
+	ath11k_mac_tx_to_ethernet(skb);
+
 	memset(skb_cb, 0, sizeof(*skb_cb));
 	skb_cb->vif = vif;
 
@@ -6538,7 +6579,7 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 		skb_cb->flags |= ATH11K_SKB_CIPHER_SET;
 	}
 
-	if (info_flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
+	if (info->flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
 		skb_cb->flags |= ATH11K_SKB_HW_80211_ENCAP;
 	} else if (ieee80211_is_mgmt(hdr->frame_control)) {
 		is_prb_rsp = ieee80211_is_probe_resp(hdr->frame_control);
-- 
2.53.0


