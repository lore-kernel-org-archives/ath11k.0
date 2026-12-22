Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5536B606A31A
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pZPXdDPL;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=g9ux8try
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=; b=pZPXdDPLEZs3gR
	ecaAEcnPOb1G1dmdea6kdSNQoxJZvvlIdK8R3kpzxErzEzmdU9OLmNXB5uo0POvysSSH125c6WbSH
	A+84sSr+i5xwkMf7KAY8mOzk45JKsM1Z/p6UdaZiHUkrCAQLf+u25gnuIysALv2FIuAdP3fFPcaYL
	0Oyv6oMpsv63lSNYakqpu5qFEJeqGlUVrQ1iUL8PGAMDoh0D8Lz4BAXxhlWVFcE5E49GCwFJTfi8j
	4YMUEGQfybSCtIcUlkv6v/evypTvx6bSkXh6a2BX1EbAOU8g62tzAXOCdI3dfyyfGFW6Af2z/928k
	IZDhzc84lyb+y1BB9/jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rz-0000000BMPs-46OT;
	Tue, 22 Dec 2026 19:23:07 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rl-0000000BM7x-3QHV
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:23:06 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c530a7692bcso143996366b.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967372; x=1798572172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
        b=g9ux8tryjgeiDKdBt/Ji3xTkOqynXwrWoVblU+BjLO2L6UvM0aMfPq+eToqYouSeOO
         lc+eSBgrE/AnPiM2vYwoJAzx/aj9g3Ggj7XBMEz1PyzO4Nc4saqrjzQFGmQmN1nfX6LA
         Ag/VGpAs9uuoaB/+rygMO4xUI0qJtbdPC/r/Ru7EesPNoX4RaSBYCoVlPWpFlthbFlow
         +2+P7DW+GHR63d1gecqt30NXyJPLe3efu+krh9zL9tjBIjPYZXLNKKwdZ5d4UKiLB1OI
         TpKKfk+gux1w9pM22iWLZOPU2/Uke6qd4O/+ldII7pxS/NL8YPhmO5ae02j831UE1d+B
         +JOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967372; x=1798572172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5QW+bvmvIpy/odVZaoRouLCXvkds8CRyvObMvF5BG0=;
        b=leir8PXeXi8LvFx0ZBdpXnW9zrnwCNWs1pbQrhYc5bS2/A4k61tewJjLyuqg5ki9Il
         L8fTQOuKxLI88ZwzqB7W+pJsVpu6W8UWMRTybR3uAdesG5XXjn8hXuhEi0u4fBJPs/m0
         eW+gZxI0DArkz1rB1YatyuXvecCCzJrSwmxREty3jDOqbLObHQesOnfWqwbSmIEWGn9p
         1ZNwP6gi4SiKSQTFaZn0dDIydZb232Re6gBnsDC7Wmp7wYN+0nf1BG8lB6eKTTqXFJgn
         vPLEwV0pURKd6XorUeW6+02DtpcwAHjCLa3Um1JHw04Rn8kpYJNkS3UuLIyqA6gsDNMJ
         4inw==
X-Forwarded-Encrypted: i=1; AL+hErEAiMVm2TpoGucSXScCz2zoI+bP6YMSaABM97ufiY5DQzIYAKeWcG5/56Ayk09x4ArEqo5ymOY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFLy3WVznsT4wntt0xcvK3+7cTkJzuJiFgjtux/zDsj0UibWwNO
	bg7Y9W+ppNk5a3Z/aV/0ABfAwBh3ZNFFhAOSZtNYTvochdemiq3cZrqA71E84kwixQ==
X-Gm-Gg: AZFdTZeVxc84z5Tjfvp1AwHljdmwA3Vl/y7iXA+kkjyVUwxZ24Hx7PivBAGfeRrZkn3
	Bz44f7/vo6HbAYsOIxUML+LqADJASYRkhSwHQUFcvZ+3tTdBnSNmPEquJJcFj8QZfae0UFnZzYu
	c0t2UMK23jqwJECl+5QzWgIrXaMrdBtqEeqO0D2daYGe4bwJLx7I0nqPeUTZCKafwrkWCK4Y0Kd
	oynCbQmqkrnV5RLE9RKC4DD2Ig3CnmkYoRxc3ChWtvIVeIvGpag9pjNWNaWn0p2PGl+x7rWh8Fi
	FsksxG790jslioIk829aMtSD/noEDahC5mAN4IFZiTw0UjMvMjJdsT9aFRLNmV+cbVyT41z5N3Y
	wxPbZDDRmW9MJPoyBPXIiI3db0Uk3pmi5SBbMR2FcTV/Wo2vPWI1SQtZ5XhStG1B7Ooyx0xTKC7
	vcn3oiiFq7ksW8cKC8IH9xBiWxIDaeO7+ZF6MzysjY+yJ2+adPjBKjDQ+xUMlkyhlmsUCjZp8sr
	tm9Aj55CrkO+xy+C45l558FxaGTM19Bz1JZDzqbQQ1D6nOK1akL9hWfVSXlU0V50eYvOLDfNAm/
	N9yj6JCqxM7R4+ptQ5P/o3y+oy2z7iZGZ3HvhRjMvhIyCJ3VO3ikKYw6338ezIsnQ0UgYm9Ujxo
	2NL6P+LH13TVCslr+dFar+8gzlLCI/D7tQM0Cdr8YyHJFUbQicYFPm/2MaDc7+POOPZ579sNRxL
	Fb6eDS0Y4V7PooxmW99RCfViIbQx/rdDvE8ngYjCQsLsZhxWY4AIy8qm9+XhAUh2YjgMHv6WYLh
	9s9yc1NSS8MCRxs2pvJCSzctcXSNs6j0XzdfT5hH5lEAjK15mo/AeKDwcjdxZeyAIz2lCqFcwEe
	y8rwmnJPW9AAqf3clLbYr2hPTuTsTCU=
X-Received: by 2002:a17:907:7b83:b0:c55:5775:2705 with SMTP id a640c23a62f3a-c59ea9641fcmr221145466b.49.1797967371919;
        Tue, 22 Dec 2026 11:22:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm272828966b.50.2026.12.22.11.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 3/3] wifi: mac80211: let drivers look up the RX netdev of a station
Date: Tue, 22 Dec 2026 20:22:45 +0100
Message-ID: <20261222192245.297995-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222192245.297995-1-julius@bairaktaris.de>
References: <20261222192245.297995-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112253_862015_77498D30 
X-CRM114-Status: GOOD (  11.60  )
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

A driver that merges received TCP segments has to follow the GRO settings
of the netdev the frames end up on. For a station on an AP_VLAN that is
not the netdev of the vif, and only mac80211 knows it.

Add ieee80211_sta_rx_netdev().

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/mac80211.h | 13 +++++++++++++
 net/mac80211/rx.c      |  9 +++++++++
 2 files changed, 22 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..5fd59a9105aa4 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -5484,6 +5484,19 @@ void ieee80211_rx_napi(struct ieee80211_hw *hw,
 		       struct ieee80211_link_sta *link_sta,
 		       struct sk_buff *skb, struct napi_struct *napi);
 
+/**
+ * ieee80211_sta_rx_netdev - the netdev the 802.3 frames of a station reach
+ * @sta: the station
+ *
+ * This is the AP_VLAN interface of the station if it is on one. Drivers that
+ * merge received frames look up the GRO settings there.
+ *
+ * Must be called under RCU.
+ *
+ * Return: the netdev, or %NULL if frames of @sta cannot take the 802.3 path
+ */
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *sta);
+
 /**
  * ieee80211_rx - receive frame
  *
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 4ce44127e6f8a..c32f5c814757b 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5335,6 +5335,15 @@ static bool ieee80211_prepare_and_rx_handle(struct ieee80211_rx_data *rx,
 	return true;
 }
 
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *pubsta)
+{
+	struct sta_info *sta = container_of(pubsta, struct sta_info, sta);
+	struct ieee80211_fast_rx *fast_rx = rcu_dereference(sta->fast_rx);
+
+	return fast_rx ? fast_rx->dev : NULL;
+}
+EXPORT_SYMBOL(ieee80211_sta_rx_netdev);
+
 static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct ieee80211_link_sta *link_pubsta,
 				       struct sk_buff *skb,
-- 
2.53.0


