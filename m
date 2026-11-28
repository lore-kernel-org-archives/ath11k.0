Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74729606A6A7
	for <ath11k@archiver.kernel.org>; Sat, 28 Nov 2026 23:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NlBUv0Jk;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fr3xqvWO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tozmZWON6cgObLbO6nPgjdbm2DM5AvOKdtD63Bd5pe8=; b=NlBUv0JkU5dJxmb3Ar6AXHiDKR
	Dzmzl3CNmVz285XNNxZHcrQk9fT8RRv3vyO/XzEaKaccNj0j7864NMYORfC4rpySLgKM5N9xC3qxA
	cUaueDCUIEMTaN9MDPAguZ25gKgMEn4+JcWh4QmvWdYNMIEGmQAQro7aWi+026ECiW5WrMDy9g8Qm
	VjK4oVAYXYIEuHC7NjNmWFtI499gLAVB3gOkP11Rj9ZMxq1k+c348vV97Mbc9lP1cpaAQLn7IawlW
	CmN7R3xtUEs5ZmH0MPeJZ2oCRQkNJiTo1/S5Sc22d4Y6effkszYPemuOprWLDutYp5UFbXtv7vzxJ
	oBiqdK+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS25-00000001K7W-17cd;
	Sat, 28 Nov 2026 23:40:41 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXS23-00000001K6i-0l6T
	for ath11k@lists.infradead.org;
	Sat, 28 Nov 2026 23:40:40 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so1639828766b.2
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 15:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909237; x=1796514037; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tozmZWON6cgObLbO6nPgjdbm2DM5AvOKdtD63Bd5pe8=;
        b=fr3xqvWOsZi9ulQ/Z8HSMZeWi4K8T1a+Wynqby9Jhr40VPKRFB2Bg1kwyJGYYdd0gw
         OHCbg+493jeeucQ/ZjUn8pzn6GK0BKUHEYGAhFM/JO2K5gche5VeYg4V2VFpYtHfR+vb
         ZB4H6VY3n1gxxLvo4TziyBgPQLOaXksuU5F07/Hwkj7Ok/uLRcj9RPlRy+M7nX5TlTbz
         /gXfK/6/NkpEEQ4XtEOZ+5sXFe8/aj8q5PZOL1qq90InZ3yCMkvMapSA7W7WcKSKzCJN
         ndSeG/oPpjKraL2qLvfXQoK4TaDp/qUlA+QBYjZXkdrSCMfirBqhKJ72fX9g0SxoYM0V
         hLfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909237; x=1796514037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tozmZWON6cgObLbO6nPgjdbm2DM5AvOKdtD63Bd5pe8=;
        b=E7WPHpczCpMJvWzMmUCohn3Uh+O9NBv5aV92Km6i0UaJXzVmC6Muw50nP31vcvlftu
         cbmRz/mI8807uD7AwrvVAXa7jnc7RLqISo8tzgfnNI49Z1jBEz9Z/aS7jmhZPFmWi9zm
         yz+cuXZp4waUevMrv+xOp04Xd6drGl8y+CbCAq81n82/HOEGVJsHR+n9KJQNblPSum8a
         8TcBTQLip2/6rznjBQwAITVHT+7XDF/QwwaMrAXHv/u8uSsErc3cLXRwiyVdth+A33ls
         meZnhx/MRnIT72LL9rwu24CtwG7oGLCMS7zq35KYT9mAPNDFZfKat4necEHmoTpmMsm7
         UuDQ==
X-Forwarded-Encrypted: i=1; AL+hErFE4g3vuQJJNzV+2d/AC7vsb5ugsY3zu3GjnY+vqtF5XgxdK55UXsGNCfbD7FnHLlYadxEX/ak=@lists.infradead.org
X-Gm-Message-State: APuU4Z8iE7qjAAc5/wpU+IMnsQLa4Gs6O/1lMyf5CfhI2nwKaOUjxPVV
	HVpnP2kiktplx74Z6sVl3Pix3u9lSKkFZYuVk4AKS1VUxiXX7EIlPKy7Zzrxw/09xw==
X-Gm-Gg: AZFdTZf0BLtFkpitxTz4HSmi5ux+iEYhIWFy4UfNAIV7gL1xuOGW2SL6EEML3ALe91c
	FBLHB8uJi6VPf3VJ6hhZP5Y7XTGGUplnIwigc1q1MEtB9ZTqo0mMvRRxPA90FLzriwipe5hZ1FC
	V6SYPafzHgRVLAk3tSsXdzcm6fVdJhoO3OqrAOAjIHIVLMpYsrxBGuuEwxb1s6MQ/D1stheUwtS
	PJ9BZ70Tdb3r3ivDu1SVvxdI4+oVI8q0ffYa3x1gbPWmmbCFZFQQR7iphxPFEVcPTe3ppgT+0oK
	4QrrhpgCvYB+48TYeSibfdK+VyvNmw91Z1uqcRDmGerhaiALGxVjd/fPXCODLpJ2CP904OXXDkT
	ZXKWvcruYsvBI8jhFq+4Ilv2/ppDZUUXRzy5eSJehg5zvNrH7+MmIib7fbZCTWYV0FXVyjxphYE
	uLkNwNwq16dL0Wyb4IES68JCz9i7qOGFn2PVDswNK1RMSiOzuksremJRskBHdCyly8Bslx2ONn3
	IcjZtvCKU0WUWKXtriTCqSdKLPtIgzKa1HzdPWF7lLuJbwCDaa5wVnJ8A8gm55OAcuYiEQ2EJc1
	skq2qsofxjDmjLfLy11N5LPJZ+u5naZktK9v4EsIhTNs6NH9T1oqttiaaDgo+XarMpNz/ROJ/Sb
	VqGAG0RD8oHZGFKG3JREPos1odRl4DFiWC8xJzh9sw0vO4jSMbNDFE063QjbKLM/nwQaPNgFMfJ
	Eqm4VVGzvp+/udOlp4OIz0jZoyhPkM6IB1lU9ATPKueZ1obZ2GKUGHD1wrbbKQveCSqVB+DpbAI
	b2tI/KkMulMVLofx4D9dkx5qJlphw+Antt0esAsWHjTj/UvPY3EWbebgSQKR2vdaAfN2Yw+z8BE
	qae0DqsdRbBsoWg=
X-Received: by 2002:a17:907:a890:b0:c51:24a3:fdcd with SMTP id a640c23a62f3a-c513aace71fmr2419203666b.17.1795909237082;
        Sat, 28 Nov 2026 15:40:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 00/10] wifi: ath11k: airtime queue limits, airtime fairness and a driver TXQ scheduler
Date: Sun, 29 Nov 2026 00:40:29 +0100
Message-ID: <20261128234039.2255455-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_154039_269626_7F9E9F7E 
X-CRM114-Status: GOOD (  15.44  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k sets neither NL80211_EXT_FEATURE_AQL nor
NL80211_EXT_FEATURE_AIRTIME_FAIRNESS, so a saturated download queues
every frame in the hardware TX rings, where there is no AQM. This series
sets both, registers tx and rx airtime, and runs the TXQ scheduler from
the driver and from tx completion.

IPQ8074 AP, TCP download from a wired host to one 1x1 VHT80 station,
default limits, 20 s, three interleaved runs per arm, measured on v5:

                        Mbit/s              sender RTT mean ms
  auto rate  without    92.9, 94.4, 94.3    111, 232, 231
             with       93.7, 88.0, 93.6    124,  51, 167
  VHT MCS 0  without    21.4, 22.3, 22.6    587, 550, 526
             with       22.9, 22.2, 22.3     44,  42,  43

The v6 changes to 5/10 (the share of a multi-user PPDU) and 9/10 (ending
a round on a full MSDU idr) do not act with one single-user station
below the idr limit, so the table stands. On v6, a routed TCP download
to one HE160 station at 883 to 923 Mbit/s logged no "failed to transmit
frame", six runs with aql_enable set to 0 in debugfs and six with it set
to 1 (IPQ8074 hw2.0, WLAN.HK.2.9.0.1-02146).

On v5, airtime weights are accepted but leave a 2x2 HE160 station at 45
to 49% of the airtime against a 1x1 VHT80 station at 1:1, 4:1 and 1:4,
because the firmware serves every station with frames queued in turn.
Ending the round at 256 MSDUs in flight, as Toke suggested, gives the
HE160 station 65 to 80% at 4:1, but at 1:1 its aggregates shrink from
258 to 100 MSDUs (one run) and the two-station throughput drops by a
third, so the series leaves it out.

2/10 is new. With the AQL flag set by 3/10, mac80211 charges each frame's
airtime to its station; ath11k freed a dropped encap offloaded frame
with ieee80211_free_txskb(), which finds the station only from an
802.11 header, so the charge stayed with the station. v6 carried a
mac80211 patch for this [2]; Felix asked for the driver to pass the
station instead [3], and 2/10 does that. A station hits this when
ath11k_dp_tx() refuses its frames ("failed to transmit frame"), as on a
full MSDU idr or while a firmware crash is flushed: once the leaked
charge reaches the 12000 us high limit, its queue gets no frame until
it reassociates. Mainline is not affected, since only this series sets
the AQL flag. Found by an LLM review of the tx status paths.

The series is based on "wifi: ath11k/ath12k: implement TX flow control"
v8 [1], patches 1-3, which is not in ath-next yet; it applies after them.

I used Claude (Anthropic) to help write these patches.

Changes in v7:
 - new patch 2: return a dropped encap frame to mac80211 with its
   station through ieee80211_tx_status_ext(), replacing the mac80211
   patch [2], as Felix Fietkau asked [3]
 - patch 1: commit message names patch 2 for the charge of an encap
   frame
 - rebased onto ath-next 18d0bedbb5f0
 - v6: https://lore.kernel.org/all/20261122181145.1015729-1-julius@bairaktaris.de/

Changes in v6 (v6 patch numbers):
 - patch 1: return the frames in flight to mac80211 on firmware recovery
 - patch 2: report the tx completion rate on single pdev chips, which
   stayed at the 4 us airtime floor
 - patch 4: charge each user of a downlink OFDMA or MU-MIMO PPDU its
   share of the PPDU duration, the duration divided by num_users, not
   the whole duration; reported by Christopher Griffin
 - patch 7: register rx airtime under ab->base_lock; mac80211 frees the
   station without a grace period after the peer drops it
 - patch 8: end a round also when the ring's MSDU idr is full, so no
   frame is dequeued only to be dropped; reported by Christopher Griffin
 - patch 8: end a round only while a frame is pending, and mark the
   access category before reading the pending counts, so a completion
   cannot miss the mark
 - patch 8: drop the management queue from the commit message; ath11k
   has no management TXQ
 - rebased onto ath-next 1983b40acfcb
 - v5: https://lore.kernel.org/all/20261018174904.1757161-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261021060725.242681-1-jtornosm@redhat.com/
[2] https://lore.kernel.org/all/20261122150541.3117507-1-julius@bairaktaris.de/
[3] https://lore.kernel.org/all/8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name/

Julius Bairaktaris (10):
  wifi: ath11k: free tx skbs through ieee80211_free_txskb()
  wifi: ath11k: report a dropped frame with its station
  wifi: ath11k: enable airtime queue limits
  wifi: ath11k: report the pending tx MSDU count in soc_dp_stats
  wifi: ath11k: report tx airtime and enable airtime fairness
  wifi: ath11k: schedule TXQs from the driver
  wifi: ath11k: run the TXQ scheduler on tx completion
  wifi: ath11k: charge received airtime to the station deficit
  wifi: ath11k: stop a scheduling round when the hardware is full
  wifi: ath11k: budget the tx completion handler

 drivers/net/wireless/ath/ath11k/core.c    |   1 +
 drivers/net/wireless/ath/ath11k/core.h    |   9 +
 drivers/net/wireless/ath/ath11k/debugfs.c |  10 +
 drivers/net/wireless/ath/ath11k/dp.c      |  11 +-
 drivers/net/wireless/ath/ath11k/dp.h      |   6 +-
 drivers/net/wireless/ath/ath11k/dp_rx.c   |  34 +++-
 drivers/net/wireless/ath/ath11k/dp_tx.c   | 229 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h   |   7 +-
 drivers/net/wireless/ath/ath11k/mac.c     | 112 +++++++++--
 drivers/net/wireless/ath/ath11k/mac.h     |   1 +
 10 files changed, 383 insertions(+), 37 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
prerequisite-message-id: <20261021060725.242681-1-jtornosm@redhat.com>
prerequisite-patch-id: ff44eb6f1d673e75bc013e3ffc870d7d30252c17
prerequisite-patch-id: 2cde5e2a788f79e4b8c858a60ec11cd120b1b97e
prerequisite-patch-id: c86d3c9047c851f45b5d46398850c9d810d82258
-- 
2.53.0


