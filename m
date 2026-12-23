Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78921606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BbEe6kKE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ll61/Vhr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GU5lxEVSeExF/2XRl9/65cuamDXu0IWg60RRLhsG2J8=; b=BbEe6kKEnQcPRh
	/Jku9/clPy5pWPVWjtftaqqdaxGipvuJsc5h2b1NeQycmM5j3SfEEohQRl9k/CzYUUcpF3VjarXu/
	hF+nsTkUTdhj9JRCMq66ntN8cj9c9/nzUl2xwzvFQmMbeGbs4UK3df6h8peiOZuIUuchH282d59VK
	mmXyJ27L7IWIkPr3GWaO9d0XIObA8jFlW/rWJtAhk0Qt1wCPgI1pGd7EexZwAAfCHhp8XqF9XiclT
	kwuOQ6fScxqJaXK1a8Ne+cBmJW0/pHBeTUaOZVE+2evqyHmPWRYXORAyMIZbgLEqfXPTd/D67vuNF
	QHcLpJgBSaKcKFtVBELg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG7L-0000000CdZY-0aG9;
	Wed, 23 Dec 2026 06:46:31 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG72-0000000CdVt-1hF8
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:46:30 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5690bc00e9so262699766b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008370; x=1798613170; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GU5lxEVSeExF/2XRl9/65cuamDXu0IWg60RRLhsG2J8=;
        b=Ll61/Vhrq43R5inQu9KSUjj5YGIzYntorkD3pWMb19zsJpzgR8nMlYlN19yGiicIpb
         RDAzoMA/EtdX26bdm6U32NAl097ki9h3kn+pPFNTNy/sNG7X/6gQ5T7WD+Gh5QMRbb36
         lhcQgCJfZq6OVxobXJqxCH6AfKDyT1NifYW6PGW4Xbb7W63Kz+mnS63cZuA/VeSfjuJ5
         4v+TDmhf1iZl53iPJwSwJznJycX7HtQxmDR/rNnxv1mm1YQ7iIounLqeQ/q+DVZvBijN
         5Ls3S1AfX/V0RzUzpWMrtLGz3unqTlqqhspsGLpae1GURzAF1G19dBYu9U/UwiiuGZix
         R3Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008370; x=1798613170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GU5lxEVSeExF/2XRl9/65cuamDXu0IWg60RRLhsG2J8=;
        b=yi2u7C6LLb+R1UiDe5lNJ7/Vh5mQ/YK2EwAtolQ3t0zJsBIafv8rWHw/6z17+a98ND
         3wblDJ4G2Lmr6qN9vdL1j99iKxeYqCmW5x2wY7vQaipsiJmmA+9Pj0wAWY3vbQRsZQBY
         r63FjjCaEa5st4qei4kZ7o2481nZ+BoQ1bfvO1ry60LU2BnAMyy7NC5exzxKjduNxvFr
         zrm6/g09Pr4lZ0IxM5foexGVV98eqF2fNO0AVhEnG84ciKv5siY7Gk6fBJGaKp/Fb9wO
         u5BkvP8jqUXrwqpmOLoArbvwjjsy1ggQvJ+zfl1Kew5dGlpcCeto85i+s2Axu6iF5XHi
         r95A==
X-Forwarded-Encrypted: i=1; AL+hErFjhOGhJ1DsVVzjzQjDHjV7Gqan8waI4LILE3mEfOs1Aw44lSJ3iyhxSbxgBBh/ZFtOMsaSXHs=@lists.infradead.org
X-Gm-Message-State: AB4q+uHaWsXWu9eQLuA0q+9V4L7MkXrxaXK+jgljfxOt4z8rdSqMCgwN
	BAkBesj8aIOmhcZe6CCRcEdp6TWhbKsop6aw6ZtCiZJIVPLD5QT2kpXftrVyEKh5+g==
X-Gm-Gg: AZFdTZeXHoXUoAZQkObG7i2Hx3wUlaF2PwPzDEF/o+TAQIBo5EWaEwzTRBsZafencLc
	lopy+ZfT5IO5JXgH9IxOp6r+ZyZykuauMg8jlyfS0FGw2edeLBQ4lrKbPu3W9Fbiaw6xibUiA4U
	Dycrsd/cv2WI/6m7jbZgSqTsL0yn+RRzx4FR3M/jjlXp1CScwXSvWM83gXHsorWcncoOWuoCoUK
	BZc5VdambJ12UYJ5rARcawcEE0YFqUTtk3Ttuab/iSTMPK15OVCCvdGWtCa7tD21xeboie40NzZ
	k8fUcfAhUvwWbZPJvKhEf6lGvcKtVe1FVIZpoDDnnvl5Du7DiV0fkOiBotkHglsDQBgqKuHu7ts
	X+hAVo/A55KXLFiFylpevJfM3yJJ+Z2l4oxfvJGqfjhXA3mM/EvLpDRmLA45rlfbFXd7Ow2WVzp
	k99z9c0b456WGwDJPN6nQRl1porwJjYo063rF05uh5+M7c8r8sQaWoIpXfdunzZ2FFoWTxNLRQM
	b0cVqOWL2iuv9M0lSIg6Gyi1qMcC2MuwcV/ILG6oDEGlPVkwBAHS6BBYV7sSaWgyc/ZndDsxagt
	JJJXd+ORbjWzy4Hlu5augmCLX0er4QEx11HFGATogYqXXBTOUiZCIoQKJY+O5UT63m0MwGsm0uX
	AIbA4TienPK5uU7Mg4eTUsrL7+K91vMUXONZIxyjzeOW0KUITN4+cWItqV39b+7kd+8JIDjgUBm
	fP2gaAQwokvGTwE2OS7ldR7tPAdqS1sMv0exBOFUeWYL2GqYTOLFSK4gLAb29lUX+g8vsoqeKL0
	2LSFAGhOF72eY52+QzpRdh1zc7AiFtY2yz3BRncUYmdhrf/yB2m8pEYbenYV9cA9+rT48kpb2VH
	pUcRKTB1oKdnrAgbpGhMe1EGM/8YEkuZ/g==
X-Received: by 2002:a17:907:a0c9:b0:c56:c2ac:cd22 with SMTP id a640c23a62f3a-c59ea7f915cmr317284066b.26.1798008370500;
        Tue, 22 Dec 2026 22:46:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 1/4] wifi: mac80211: use the encap offload on AP_VLANs opened before the AP
Date: Wed, 23 Dec 2026 07:46:05 +0100
Message-ID: <77ef0bb8893b13472bef8ee8ebb42f966f5c5c32.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007919.git.julius@bairaktaris.de>
References: <cover.1798007919.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224614_428660_577B7CBF 
X-CRM114-Status: GOOD (  11.25  )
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

ieee80211_do_open() selects the netdev ops for the encapsulation offload
of an AP_VLAN interface only while its AP is active. hostapd creates and
opens the interfaces of a vlan_file before it starts the AP, and
ieee80211_start_ap() then only sets their carrier. They keep the 802.11
transmit path, whatever the driver offloads, until they are closed and
opened again.

Select the ops when the AP starts as well.

Fixes: 6aea26ce5a4c ("mac80211: rework tx encapsulation offload API")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/cfg.c         | 4 +++-
 net/mac80211/ieee80211_i.h | 1 +
 net/mac80211/iface.c       | 2 +-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index ae01f87c3f7bb..1771be937af79 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -2001,8 +2001,10 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 	if (ieee80211_num_beaconing_links(sdata) <= 1)
 		netif_carrier_on(dev);
 
-	list_for_each_entry(vlan, &sdata->u.ap.vlans, u.vlan.list)
+	list_for_each_entry(vlan, &sdata->u.ap.vlans, u.vlan.list) {
+		ieee80211_set_vif_encap_ops(vlan);
 		netif_carrier_on(vlan->dev);
+	}
 
 	return 0;
 
diff --git a/net/mac80211/ieee80211_i.h b/net/mac80211/ieee80211_i.h
index a74b1e7117337..803cf9470630c 100644
--- a/net/mac80211/ieee80211_i.h
+++ b/net/mac80211/ieee80211_i.h
@@ -2281,6 +2281,7 @@ bool __ieee80211_recalc_txpower(struct ieee80211_link_data *link);
 void ieee80211_recalc_txpower(struct ieee80211_link_data *link,
 			      bool update_bss);
 void ieee80211_recalc_offload(struct ieee80211_local *local);
+void ieee80211_set_vif_encap_ops(struct ieee80211_sub_if_data *sdata);
 
 /* link handling */
 void ieee80211_link_setup(struct ieee80211_link_data *link);
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 7fe0aca2545bf..4b4cbdd38f8f2 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -1170,7 +1170,7 @@ static bool ieee80211_set_sdata_offload_flags(struct ieee80211_sub_if_data *sdat
 	return true;
 }
 
-static void ieee80211_set_vif_encap_ops(struct ieee80211_sub_if_data *sdata)
+void ieee80211_set_vif_encap_ops(struct ieee80211_sub_if_data *sdata)
 {
 	struct ieee80211_local *local = sdata->local;
 	struct ieee80211_sub_if_data *bss = sdata;
-- 
2.53.0


