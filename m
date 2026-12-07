Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0DE606A692
	for <ath11k@archiver.kernel.org>; Mon,  7 Dec 2026 07:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q58Zzjy4;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JOdOoHuj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YNWFMwjKRmeO9iE38LOxSEXfXqBVWatANDl2CWBcrxc=; b=q58Zzjy4y9xSGrYPr4DuqrgKSY
	QNnVk/c6ER88bi5z4x20cmsvMYVrIn+JnM2X1/WJ++M3cw3a8Q0+DL1p/lvRGDQsvZAbfS2w51zDW
	f1HDcgHsmE3CMyCaOR1FCQDGevATNji3rUTSzQw6GpqNFLZrvkyP0+ZyWv1ZCX4X0t2kR9j3+zeVe
	xPxZWnRSoNiu1oWMSYebec5wztMf5rGa1TzpBgqt7A1ta7bOSpqRBK1c6YQPfRKCuzcGxeexWX2Na
	O6m/slVlE/L+6RS1biwX+HN1m7137FoldlUCK+oql8eYzz7phJhRf+8fjFSfljkVyehWKWoEU/EJY
	6yJosWaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8h-00000004mOq-1UEM;
	Mon, 07 Dec 2026 07:27:59 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT8e-00000004mNi-2mY8
	for ath11k@lists.infradead.org;
	Mon, 07 Dec 2026 07:27:58 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c553eed3da8so160275566b.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 23:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628475; x=1797233275; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNWFMwjKRmeO9iE38LOxSEXfXqBVWatANDl2CWBcrxc=;
        b=JOdOoHujk/o229n5bchEnhWl+9xeOqWaiBzQuuN5P2z2+r1S6rooU5Hqew/7Dl/gfm
         +QJpcREm3OwlwLC57mDKMxsDbrGbcxsL3SHuSbVpUyxbxAVTCwSsDcSJcqdUPUON5C8r
         edBndMos6GHTgL0wL13DQa2klHD0/R5Jxdl6Wk+7yJJF4a3zAvl+Hg+OE+9lpvmA+BpD
         dysh83kgQg0DpIB+d6t3KDtNELXBKnCXPmzZIFOYWo8JML2CBn14dYstt1upr/Jz/H/X
         M6EFLro4WTftmKDZrykG5UFNQ58eCYgTLrdHo03FcT4h7hGBAuZ4MMUXTeiUGT6CnMiz
         Ax4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628475; x=1797233275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNWFMwjKRmeO9iE38LOxSEXfXqBVWatANDl2CWBcrxc=;
        b=juI0YgZ7gH2soxpusN64Znz413EwyQ+Th6JiUFEOm5KQNuaZ7bd/ik1j5QEUUkeDd1
         y8DHZ1XkQMNL8byu5Jq1cplplL6pEp8YMhXxwLry1OSXqxoQiOOPW/nRUnJiDfts9yj6
         Zl2+G+xpM2pMR5YyuHNJHiuSbfOP82IhqjyFo5oDTM7rMYVsvSoahqOkhuHbDeeFGJLn
         XH0kgBSlHEtqrrAP7CshMwa7Rf3UnoBxhr9Ld60SA7LqzV6jn2uRlnCERfmD3VMGT2si
         MkHNXkuauzLwFvum0lc5B+D4pz4vk/U90B9XkTvKEk3Evr3PqtTxzxqBasCyTReFDAVu
         alUg==
X-Gm-Message-State: APuU4Z/5gPefMhQaP/xMPjSQs1Hrr3qsDHea6p/i378TQB/SDlUitHu5
	FTQx9GJIb7mVIGK43lxQmipU2IaE7glZGDdtImX09yqjFGhnVjzoI8pUdfXihIXHyQ==
X-Gm-Gg: AZFdTZfdmCU75qqzcDBNc4hBQWZ4K5pB5jJV522xNsiErYfKmZyWUe3VZDFeULT6SVD
	2Q7GEkEdYXVXsee5QaKdJDMN6CDpKjcyequD4UGmUn+jgJA9U8JdFaxUraztFS8Os9Ba4HViya9
	26HFMMYlhRtaY65WmSWeX3hmtQtrt5AMezin3wF48qeqR7JKVPm46+dOsFhY2d9eQLrJnVJZIeo
	XB1g0pGxoFwtABZIvJ6Q397Lg3p/ZcNc/k82CtU6cownfOn/BfD6PvlWv2xNEJsF4uZW2+vJzMH
	JIP8cKpB2chrtGOULj4umHoSbQiEvi90i7x0TBRFLj4Svtw0fFcQFpqwLHtCDN11+OzmRLlWwll
	P9APbZdQPPx44pki72MG/L5u68l2c05m70OBnmaa9HjREg8ELnTiWxEg9h0vbGvQIGhQKi3VuOL
	qyn2nni6yyMz+5SSoqyLToe0F2foybgSGRNqyJ6lDBqivgB4KlSutJiI3sXkoqxDNsEXHYgnPgV
	of91FF36GeMUt7DwFQ6tfEp3lmF0y9bMQTHvPqUMtCintkroQhHCVplCWl+gU7jInRMKuvxQxJV
	SHE42y8Yg/HaPK2DDWHn4W2evQZn9v+D1AA9Ud6auxaSlHa9iWR2mrlWqRqHq3leUoTUsN9Ipxr
	K2w5Mf34VYmd9GG8ohGjfiJqXB4tgLmntVsta1flX/reFiISJaV9Hr+CrYF12hsawoyXxfLRrA6
	vtXFYsulnfTBPwRPEroBkPBXxYisa+eWpksmrUmB7qkhFRyTkbSNNo5cbaAENLBWqmffx1NFhsS
	mOzm/BLgNHEONk/8ki3C80JXRp42HTcXOS7p4b3G906s0mRI1WzIVWONb3af3/spg+4752R68HQ
	4vLlhJva07J5R8nvRZOeEIy5qyssTDLH8uX4DzCwp6U=
X-Received: by 2002:a17:906:8e17:b0:c52:5ee1:f30 with SMTP id a640c23a62f3a-c526252226emr575410666b.48.1796628474611;
        Sun, 06 Dec 2026 23:27:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:27:54 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 00/10] wifi: ath11k: cut the per-packet cost of the RX path
Date: Mon,  7 Dec 2026 08:27:41 +0100
Message-ID: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232756_747711_4B5FADDA 
X-CRM114-Status: GOOD (  18.87  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a Xiaomi AX3600 (IPQ8074) access point with one HE160 station sending
TCP at 833-862 Mbit/s, this series lowers the share of the four CPU
cores the traffic takes from 33.0 to 27.6 % bridged and from 33.7 to
27.6 % routed over IPv4, and from 32.8 to 27.7 % bridged over IPv6
(3 runs per cell). Routed over IPv6 (31.2 to 27.9 %) and where the
station receives, the change is within the spread between runs.

The ath11k RX path spends a part of its time per received frame on work
that the hardware or a cheaper structure already provides: an allocation,
a DMA map and unmap and an IDR walk per buffer, a peer lookup done twice,
a cache invalidation per ring entry and per full buffer, bottom-half
toggles inside a region that already has them off, PPDU stats TLVs nobody
parses, and a flow hash computed again in software. This series removes
these one at a time:

1-2 give the refill ring a page_pool and replace the buffer IDR with a
    table of ids;
3   asks the firmware only for the PPDU stats TLVs the driver parses;
4   sets the skb hash from the receive engine's Toeplitz hash;
5-6 sync the new entries of a cached ring once per head read and
    prefetch the buffers of the entries ahead (cached rings only, that is
    IPQ8074, IPQ6018, QCN9074 and IPQ5018);
7   looks the peer of an MSDU up once;
8   drops a nested bottom-half disable in the reap and refill loops;
9   invalidates only the part of a page pool buffer the device wrote;
10  takes the buffer table lock once per chunk of refill buffers.

None of them changes interrupt placement or adds work on another CPU;
each takes work away from the CPU that already handles the frame.

Setup: Xiaomi AX3600 (IPQ8074 hw2.0, firmware
WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1) running OpenWrt's wireless
backports with the RX fixes, against the same build without this
series; one HE160 station, TCP, 3 runs per cell, v1 of the series. "up"
is the station sending. The CPU share is the time idle-priority
spinners lose on each core, with its standard deviation over the runs;
the busiest core is the mean over the runs of the most loaded core.

                     Mbit/s      CPU % of 4 cores        busiest core %
                     before after before      after       before after
  bridged up   IPv4   857   858  33.0 (1.7)  27.6 (0.9)     48    54
  bridged up   IPv6   846   833  32.8 (1.0)  27.7 (0.2)     49    50
  routed up    IPv4   836   862  33.7 (0.8)  27.6 (0.9)     30    47
  routed up    IPv6   833   842  31.2 (3.0)  27.9 (0.7)     60    61
  bridged down IPv4   899   914  34.6 (2.0)  33.7 (0.5)     82    77
  bridged down IPv6   878   907  34.7 (1.8)  33.3 (2.2)     66    66
  routed down  IPv4   910   937  30.5 (0.4)  29.6 (1.3)     68    74
  routed down  IPv6   897   909  28.8 (1.3)  29.7 (0.8)     56    61

In the bridged uploads and the routed IPv4 upload the drop is several
times the spread between runs; in the routed IPv6 upload and in the
downloads, where the change is between -1.4 and +0.8 points, it is
within it. Switching pktlog (lite and full) and the extended TX stats
on and off, adding and removing a monitor interface on both radios, and
unloading and reloading the modules left traffic and dmesg clean.

The profile shares in the commit messages come from perf on the same
access point, one station at 850-900 Mbit/s TCP, one run each, with
OpenWrt's version of these patches.

The series applies on top of the RX fixes v4 [1]: 1/10 and 9/10 build
on the ath11k_dp_rx_unmap_buf() its 10/14 adds, and 4/10 uses the MSDU
start accessor of its 1/14.

Changes in v2:
- Rebased on ath-next 68963d5cbe90 and the RX fixes v4 (v1 was on their
  v1). 1/10 and 9/10 add the page pool case to the unmap helper of the
  RX fixes, so a reinjected frame that is not from the pool keeps the
  DMA_BIDIRECTIONAL mapping they give it.
- 4/10: a raw A-MSDU gets no skb hash; mac80211 splits it into
  subframes that all keep the hash of the first.
- 7/10: a frame whose peer is still looked up at delivery prints the
  peer address the RX fixes copy under base_lock.
- Tested-on: separated from the other tags by a blank line.
- The cover gives the throughput and the busiest core beside the CPU
  share.
- v1: https://lore.kernel.org/all/20261123134137.718575-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261206164412.2654357-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (10):
  wifi: ath11k: use page_pool for the RX refill ring
  wifi: ath11k: replace the RX buffer IDR with a table
  wifi: ath11k: request only the PPDU stats TLVs it reads
  wifi: ath11k: set the skb hash of a received frame from the hardware
  wifi: ath11k: sync a cached ring's new entries once per head read
  wifi: ath11k: prefetch the buffers of the REO entries ahead of their
    reap
  wifi: ath11k: look the peer of a received MSDU up once
  wifi: ath11k: take the refill buffer lock without a second BH disable
  wifi: ath11k: hand the CPU only the part of a REO buffer the device
    wrote
  wifi: ath11k: give the refill buffers their ids a chunk at a time

 drivers/net/wireless/ath/ath11k/Kconfig   |   1 +
 drivers/net/wireless/ath/ath11k/core.h    |   5 +
 drivers/net/wireless/ath/ath11k/debugfs.c |  15 +-
 drivers/net/wireless/ath/ath11k/debugfs.h |  10 +
 drivers/net/wireless/ath/ath11k/dp.c      |   9 +-
 drivers/net/wireless/ath/ath11k/dp.h      |  27 +-
 drivers/net/wireless/ath/ath11k/dp_rx.c   | 696 +++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.c   |  34 ++
 drivers/net/wireless/ath/ath11k/dp_tx.h   |   1 +
 drivers/net/wireless/ath/ath11k/hal.c     | 107 +++-
 drivers/net/wireless/ath/ath11k/hal.h     |   1 +
 drivers/net/wireless/ath/ath11k/hw.c      |  22 +
 drivers/net/wireless/ath/ath11k/hw.h      |   1 +
 drivers/net/wireless/ath/ath11k/mac.c     |  13 +-
 14 files changed, 766 insertions(+), 176 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
prerequisite-message-id: <20261206164412.2654357-1-julius@bairaktaris.de>
prerequisite-patch-id: 21ab29f0989b7b696f3249c22eb8c0688608669e
prerequisite-patch-id: c00277bceaceb4635989c9ca8e29030d688a80ad
prerequisite-patch-id: cf0b8ff1ac6cef681433247e4b937a3e23af78a3
prerequisite-patch-id: 03c89df01745ac9a80653431261f9a003dbca7db
prerequisite-patch-id: cb48c0eddbe0c2fe176e8edc94c6bc40be3c48a9
prerequisite-patch-id: 1956ec85ad80b68868538070fc0e89c29603467a
prerequisite-patch-id: f42da84d3740aaf6d1e490a4bb465247c32a024e
prerequisite-patch-id: 8e025a3032f0f606c4d7864df6e79137f31bd741
prerequisite-patch-id: 87d5ac5b971f3c7eac74a39945aa37b3bed45f16
prerequisite-patch-id: 6f014f21bf3935dbe84c7a7d129dd0f978890efa
prerequisite-patch-id: 8b58653105e7642479e1b273adabe3c6699e3405
prerequisite-patch-id: 8592fc793d8ab4d60e7477eccd3c79fd698dc04b
prerequisite-patch-id: 524c3597692a3a0bb863003cab62595deb371d93
prerequisite-patch-id: 1ec92bd0990b88a343af3dd3235086063c0654ea
-- 
2.53.0


