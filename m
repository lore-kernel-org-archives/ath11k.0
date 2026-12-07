Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D63606A31D
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 09:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=35agrOv6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=WMSOYd+P;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DqbnTbuV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=; b=35agrOv69l9BYX
	NpQp0uENH6RvW25M84stAX8go70McM4ld5QjhjMB0ZyVUG9b+6tgHtLmzHDrz6fUXJg+huIlZpM42
	IRM4qPXmeoVUsJeji6XWo/jXJF8NQ80gGxIfkHe65evke/Cet1DdTg3vVF/1I4uImUHxV32qI8aoA
	li4UGnEFPNq4vcvKYtDTLstsPQD2xG6h9H6Iim7zCjFbkfkoeMQCMz0tdcSvGz53hXuzpxShg8teM
	Ss8aYHeXFzYfs8uvoPLCUByxQu75EVw3B1OJk80kb/NZjNsr9w2KFMeQfG/KLNGb7B8eVGkvWuNBl
	JPA1fXXGgZOpoM3/wQoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxI-000000054i1-2wQW;
	Mon, 07 Dec 2026 09:24:20 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxH-000000054f7-0O8d
	for ath11k@bombadil.infradead.org;
	Mon, 07 Dec 2026 09:24:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=; b=WMSOYd+PK4gwsRTCGyuQdsOO12
	8jz3UqBhVyRU8eduiHmqKnIREzXLleNIh9O6NWzjV8L/7Zx2z+Vf8fitlbQpZA9uK3QuTzTm6DVGQ
	BdWck48PjUThDjIGmSHjvCMOjbsBxYEPCMUH4fWMzKyqiYLDbgH8Q1uV/v3rpq5VophkI9DJIKnYH
	OkfYauIvGbjzZQ7ZUNjvKboX6mzCnFKaJudq5zUw1M/VNRVXb0J66TFZZA/lxdnXsQwlTZ29FdegG
	IN/qrWjuD2Top0bqcNV3fcpCp1JHinKtyNKIiWyTDQmBJDUFSyJzXvdvdHAJgKveZGz1WS23lC32e
	uvdaqc3Q==;
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxA-0000000GCp8-2kxb
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 09:24:16 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3774250a12.3
        for <ath11k@lists.infradead.org>; Mon, 07 Dec 2026 01:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796635450; x=1797240250; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=;
        b=DqbnTbuVjzijkK/Jgrbih7OpCSe93cdGa2PzHKq/E9pzJRo59j6DePcIWBl9gPdZ0q
         h2lycALw85XdXutyP+8HQV9LKH/FkNXDBaq3+nCp8HNGe03wd8Mm6rvzwLVMgm126vo1
         xwIleqMOZUjlOHnVYF3WSYuNcZMeyE5ZwMyXbi101DRz+WY5Pw3vSenaKAf5GTRJPIJl
         2Wy7zHnBq45UvBvAAAyeeRig+cUK1fu59I3d2H7CaISBIFf4G8kaAYh3PTkj5MzWBIKh
         xeU/IGnq0EYC/h0u1nMUQthZK+TAGdmeAkf2C/TmrKVgmHn3RgPwGuDTQlLpfkxFRbIb
         PZ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635450; x=1797240250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=;
        b=zXK+DOxTKfT6GMnisg1NGq0wtJ631qi4wJFK2RRDLbffDP1jiFtYfviRZYiRTgKkf0
         bh68/09f6URsnIn0jmobxvNirfGok7qgjI2Uk+3IQL9R0fLVMyzh7ZdkB9A9gT0/fNTD
         mLNPG9sXKQMbRe5+898lMHzVtWaerkiKqmrTUM7esxzuTYC30pg8zTmv8kLc/TuaAQrr
         y0SCO0WAi8BfQaWzZF1hICUsrDrH10RdOukufE0USrMWc0wKhVL5bqmGXh2/KbHrbwnF
         Gd348EXua+opiGV4Y09zwr5JjIkq8O+FoJ1RmQ8BF76kZ2qMwMmLnVboRJETiwXKGVA9
         ZA8Q==
X-Gm-Message-State: AB4q+uGXQBjl7DUllnHy6f8vTqSJ8PKy/0oLFkQNtnK9R4AXQbEX50TA
	n1y4ONccqMkP6bNFMlWDjKZbpHxcFkx2/NwBOkmGerZtm/W4zGDQiWxIavwSV4jnyw==
X-Gm-Gg: AZFdTZeuk3BDjEpcshMpPjzbNpqrhRJwYruyps9yAk+o5kqY73MELqAWFo2RFUta0nH
	cx8D5LELx8E8RB8TrDL/NuHeDod9jXU5gtiEVnHcDePNA12u0K476jqOQwU//KjN6+emuWbhQQ+
	d3I2AO53KdXEyhJ4Ke6DFyj7+6RwhziPTZ4i0ukJPMQgUkvW+QXvHa7FI287ZiCD9X0oA2ff8RS
	PRASMbiixSnkhN9LeKaCBZiPc5KYlc6IKesYLAVBfEtjVMXUu0tFJni4ijXciiJTrisMl6c88x9
	D0HacuIkYqg6HQUrIF44lqBRWXYpkGrrUZldzUetUiHa3RYahYOhMP8djEE6BtYkpTYx97UlXlK
	vLd9iwwWQxPdwIApR5HO8U0xSvycTG9ufb0GRgfC4qJ+ygRPzP5/XEyQk53q03FM0FgAGnCGvrl
	8oCjxCvlO6PVbgT3tHITfeZ3u9i8fN2WJHKuBTO4t9WDT7DIW7cAqMFzCAuWI67s4EVlfvdLrH+
	qFn08K+1R0NpPhQ6R0HYLjqM9lNunXnrIw5gNuj6PFqTVDyn3RtCh8dwhGqNbYygKiPmJJU2/RX
	Zmd7fbd24gJ66fnlN7cSnpKEvZmfEcaUJG51ryMjoUO2nX7hp9UtUuqjw/wrfbaArmgaBGv0/Fl
	xG9Q1+3rUv3EyCQEYC+XXZBgAz/iNgi1rCi3inuwH+X0oo5whKDztpfqUHH9afvyV4FYcSGDkg+
	fNVFjmZfvoUk6vXF3wWDfOP5Y1I2F8ityDpZs4zSSmhQ5CXr7YG/vQ+8tQgiPHFoqJb4fyOyEMH
	Afk3hSfTXB6dApcVIT1kfoTQ34gawD6pjKEH4O5BeuyH5Nxzm94oam8v29TZG+B7H0xj9o2pdS1
	5ZDwnf323y4=
X-Received: by 2002:a05:6402:24a2:b0:6b4:2960:d38e with SMTP id 4fb4d7f45d1cf-6bcc213ef31mr5241067a12.26.1796635449788;
        Mon, 07 Dec 2026 01:24:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm2949125a12.15.2026.12.07.01.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Lee Jones <lee@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next v2 2/3] wifi: mac80211: tell a driver the netdev a station's 802.3 frames reach
Date: Mon,  7 Dec 2026 10:24:03 +0100
Message-ID: <20261207092404.3302929-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207092404.3302929-1-julius@bairaktaris.de>
References: <20261207092404.3302929-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092414_647379_B20E7DAA 
X-CRM114-Status: GOOD (  14.68  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A driver that merges the received frames of a station as GRO on the
netdev would has to know that netdev: whether GRO is on there, whether
it builds frame lists, and which host sockets it looks up. The netdev
is not the vif's for a station on an AP_VLAN interface, and only
mac80211 knows which one the frames reach: the device of the station's
fast_rx, which __ieee80211_rx_handle_8023() delivers them to and drops
them without.

Add ieee80211_sta_rx_netdev(), which returns that device under RCU, or
NULL while the station has no fast_rx.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change since the RFC.

 include/net/mac80211.h | 17 +++++++++++++++++
 net/mac80211/rx.c      |  9 +++++++++
 2 files changed, 26 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..ee13014adf7c9 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -5484,6 +5484,23 @@ void ieee80211_rx_napi(struct ieee80211_hw *hw,
 		       struct ieee80211_link_sta *link_sta,
 		       struct sk_buff *skb, struct napi_struct *napi);
 
+/**
+ * ieee80211_sta_rx_netdev - the netdev the 802.3 frames of a station reach
+ * @sta: the station
+ *
+ * A frame the driver hands over with %RX_FLAG_8023 for @sta enters the stack
+ * on this netdev: the station's AP_VLAN interface if it is on one, else the
+ * interface of its vif. A driver that prepares such frames for the receive
+ * path of the netdev, as merging them the way its GRO would, reads the
+ * netdev's settings from it.
+ *
+ * Must be called under RCU; the netdev may be used until the read side
+ * critical section ends.
+ *
+ * Return: the netdev, or %NULL while frames of @sta take no 802.3 path.
+ */
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *sta);
+
 /**
  * ieee80211_rx - receive frame
  *
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 69e7114517825..223ab77d4607f 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5345,6 +5345,15 @@ static bool ieee80211_prepare_and_rx_handle(struct ieee80211_rx_data *rx,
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


