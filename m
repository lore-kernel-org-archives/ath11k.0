Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66EE606A321
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 00:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hhkRKtCo;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SO/Ps8Mk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H5hzf07fzRxdmTX8qCI7flP9cuqxWjZR4lCpkO8ZEqY=; b=hhkRKtCoHwX5vqX0XwOpAtE1c+
	sasJdE24rns+lSWWENAddmwDlKAd5JVoFIVaKQLOEHm+SSTtbTfklVwFexV/idxghoxlRJ6XIlTYG
	+Qkec/piXfIjNKL/U6GCCE3iIOHPKeQwkiAs+WrUk8mtwwNqyWol00eGnifi5mGkFkXyVBk0fnivY
	G3vHrWNlb7ADvXnR3pgaaJEfhzWc8OkmsGVkat4CfD62Be2CcFHbJrLN+7hRJTTK1UyykJs++UFZm
	JKkZOfz8F8o0YjK2QxycDAK4trEm/ruIxFer+dyJYSar4/8in1NkHCtkehDtT0CumPiIP5PVBeNJj
	phKf/D8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSoQ-00000001N7K-0F5v;
	Sun, 29 Nov 2026 00:30:38 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXSoN-00000001N6P-0epo
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 00:30:36 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1539899066b.3
        for <ath11k@lists.infradead.org>; Sat, 28 Nov 2026 16:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912233; x=1796517033; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5hzf07fzRxdmTX8qCI7flP9cuqxWjZR4lCpkO8ZEqY=;
        b=SO/Ps8Mk/edRx+OXy/5QMbuOJq4IKicCK5W3pYk3iwcdvr5zrR53WfOAVxnbxrUORa
         MxCq6ZzCGp5OslNZo8yo/Ph3uOkwVpqr19p4utbPQae/ZTu3hUieNg7tmdDsSrU9Wncf
         6noV/IcP+pKPABPK6AyzR+xfjJodlhPXleNfIcONR8IFGW2aNK8hsxQSGOekIZyzCWnI
         7h/qf5IIRbDW5DDfZDWTz4tSbrQrHDp6tEkonwij+SoWJvJtUGojDkSvlCyqXNjg53+O
         zyndri7xnlXSJ1w4MrdYiN6ncDgn6qtQGxrvRv4PdGVKWr72xSFwDt0VAHiXHm62hbB2
         eT9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912233; x=1796517033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5hzf07fzRxdmTX8qCI7flP9cuqxWjZR4lCpkO8ZEqY=;
        b=TsVWbdkAcILrHJcegkw1bn01rfrZzd3q84qvtQWMBSqwGwM5x2uIsgUAevQQb43La0
         uU3lRYTAX/TZ/7dPcsVssteXuurkKjawBpzX278m+YbOBWJyBn1K6p2u7m9La+x1mJT5
         D4+0R0+9/6BKujRnathJlVb3izrkndHmsimbGWwcsDXQ8FxoiYvuq7W97NReTFUoTsPc
         hAgn4TmLBEg5m95jc9Z56LJOjy5atTOItYZplJFzZzjR+yfz+enh6ErOtAj05hXCEVma
         zI31T2usTJ1Ppl079Q1u4gKaB/SW2Lpg9VCD/E6SBgWb+Lk/iqggf2ZQra6D0J+0aPlH
         rqFQ==
X-Forwarded-Encrypted: i=1; AL+hErF0bH4RNeHKFIOauV3zf62qNsbcGaZUDYvtN3xywkuFOSxCuBQMuCU7RoLGKev6LIZT6tC3t+k=@lists.infradead.org
X-Gm-Message-State: APuU4Z/pUorfGpl7Yrx7366i32fBJipvhdxgrtMxjy3TqjaEOTHXOgAq
	sTZC9N1Nouv6notemeFHZErO4iXeIqr9qgG3aAOZkvlKDTBVoJtQjLfKAt3XEWD8+Q==
X-Gm-Gg: AZFdTZfD/mYEAJvEi6IYwiY4YnmkLIyoa/g+Ae6+uYbf1thh1RsSsP1In2MVpoYpT/y
	RPBAdfryqCSf4SsgKM+yl9dSWqYDnp2qMYEiNlO0xz2d2AHb2Z3ld0vgnF84gwtKdCXDg6xuL7t
	JH5zTgh/y5UuyPTdgVdwgw+KaaL7AAbmM8cZYbcoIcY3roZ6f2JfmkOdZxayBJDe410XZnqeEPw
	AYDisD7FBPub1cyKuV8mYA1wcJUXUO/F4SSxIgyWJm7jqRY7E86p765LfwL+d01ckf0YG67o2T/
	MLUhzzj+LuyCWSob74UzNV4AcuuXpcWd04FDUH/k3OsWnKqtSmbJNDZ903gg0PUQHmso9VmBrBa
	65sgzkyP1cx23ehsLYPlLEkk2aG8gsRbdmTZzhJfPH74NHdZ/+nq3NivTfZOInbUIRswyuYMqIX
	bv560EATpMFnGhcoj5nDoWcTXQKYUtVqB1HlnohyhdmBrNEzSBWQlFtwBwv9rHlXnGZf7MMU/D+
	M8eatbjxa7wF6BlSFXxNAIHJLNKsIzb8zacd7QXFAFJa6C6MBxmekJwSW9jA6dS0Z/ns24zPZsx
	IggGkpTeDIF6Fd3rp/8C/SE+7hkgd4gbVVpS3p4YtEsmKkChm3djsspud705KOWgy1wgDZo7wHq
	dHKM2rYLJxpWfcXrgCNAJt4rY7ZkJo3qP2iq7uoejy98+nVXIxQypNMA0RPcuybnqUFr7+WJRuV
	DIkKY7sYinIL0mD5AzPzDmHWSeFOv+Fu0+UtMMSiPVox6Ienbym6w1Nr/EPqV061VoiNVg4yAaG
	yyLpF+yxwdulPUcy2aXGk45ngitjZYpaXlJ3tjhI37tHn19hmZYPnKEx8pW3BsuR6BwDL0LswJo
	rY1YuYtwuBaK
X-Received: by 2002:a17:906:2707:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c513a39efe6mr2091113866b.2.1795912233228;
        Sat, 28 Nov 2026 16:30:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 0/9] wifi: ath11k: hardware TSO and scatter-gather with Ethernet encapsulation
Date: Sun, 29 Nov 2026 01:30:26 +0100
Message-ID: <20261129003035.214349-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_163035_238003_7BC07510 
X-CRM114-Status: GOOD (  14.55  )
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

With Ethernet encap, the TCL of IPQ8074 can send a TCP batch from MSDU
extension descriptors: one descriptor per segment lists the shared
headers and the segment's payload, and the TCL writes the IP length, IP
ID, TCP sequence number, flags and checksums into each segment. This
series uses that for TSO and scatter-gather.

Patches 1 to 4 rework the TX path the series builds on: completions
freed and their peers looked up once per run, the TCL ring taken once
per dequeue run, TXQs pushed from BH work after the receive poll, and
the TX buffer ids kept in a table. Patch 5 sends TCP batches and frames
with fragments from extension descriptors, patch 6 offers SG, TSO and
TSO6 through the mac80211 encap features, and patch 7 takes batches of
up to 64 segments, as GRO builds them on a forwarding path. Patches 8
and 9 take work out of each segment's completion.

Only IPQ8074 sets hw_params.tx_tso, the chip this ran on; Qualcomm's
open-source WLAN host driver on CodeLinaro uses one layout of this
descriptor for the whole hardware generation, and each further chip
needs its own run before its flag is set. TSO and SG take effect only in
Ethernet mode, frame_mode=2.

This depends on Jose Ignacio Tornos Martinez's TX flow control series
[1], patches 1-3, on v7 of my airtime queue limits series [2], and on
v2 of my mac80211 series [3], whose patch 4 adds the encap features
patch 6 sets; base-commit and prerequisites below.

v1 was tested on a Xiaomi AX3600 (IPQ8074 hw2.0, firmware
WLAN.HK.2.12-01460) as an AP with Ethernet encap, on OpenWrt's 6.18
kernel with wireless backports 7.2 and further ath11k receive changes,
with routed and bridged TCP over IPv4 and IPv6 to one HE160 station, 3
runs per cell. Over a full run of the eight cells the TCL segmented
2,609,390 batches of 14,450,235 segments, and none was segmented in
software. Forwarded UDP saw no loss, and the kernel log stayed clean.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
 - rebased onto ath-next 18d0bedbb5f0, airtime queue limits v7 [2] and
   mac80211 v2 [3]; v1 sat on a mac80211 patch that returned the airtime
   of a freed encap frame, which is withdrawn, and patch 2 of [2] does
   that in the driver instead
 - patch 5: the frames it drops (a batch that cannot be segmented in
   software, a software segment ath11k_dp_tx() refuses, a frame with
   fragments that cannot be made linear) go back to mac80211 through
   ath11k_dp_tx_drop() with their station, as the other dropped encap
   frames do with [2]; ieee80211_free_txskb() kept their airtime
   charge with the station. Found while rebasing onto [2].
 - patch 6: commit message: mac80211 v2 sets the encap features on every
   netdev and takes them away from frames sent without encap, and the
   AQL segmentation applies because [2] enables AQL
 - patches 4 and 5: commit message paragraphs moved above the trailers
 - v1: https://lore.kernel.org/all/20261122181213.1016590-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261021060725.242681-1-jtornosm@redhat.com/
[2] https://lore.kernel.org/all/20261128234039.2255455-1-julius@bairaktaris.de/
[3] https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/

Julius Bairaktaris (9):
  wifi: ath11k: batch TX completion frees and peer lookups
  wifi: ath11k: fill the TCL ring once per dequeue run
  wifi: ath11k: push TXQs from BH work
  wifi: ath11k: replace the TX buffer IDR with a table
  wifi: ath11k: let the TCL segment TCP batches
  wifi: ath11k: offer scatter-gather and TSO with Ethernet encap
  wifi: ath11k: take TCP batches as long as GRO builds them
  wifi: ath11k: give an extension descriptor the number of its buffer id
  wifi: ath11k: count the segments of a TX batch without an atomic

 drivers/net/wireless/ath/ath11k/core.c     |   1 +
 drivers/net/wireless/ath/ath11k/core.h     |  22 +
 drivers/net/wireless/ath/ath11k/debugfs.c  |   7 +
 drivers/net/wireless/ath/ath11k/dp.c       |  30 +-
 drivers/net/wireless/ath/ath11k/dp.h       |  54 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c    | 981 +++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h    |  16 +-
 drivers/net/wireless/ath/ath11k/hal_desc.h |  46 +
 drivers/net/wireless/ath/ath11k/hw.h       |   1 +
 drivers/net/wireless/ath/ath11k/mac.c      | 157 +++-
 10 files changed, 1167 insertions(+), 148 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
prerequisite-message-id: <20261021060725.242681-1-jtornosm@redhat.com>
prerequisite-message-id: <20261128234039.2255455-1-julius@bairaktaris.de>
prerequisite-message-id: <20261128160335.1815537-1-julius@bairaktaris.de>
prerequisite-patch-id: ff44eb6f1d673e75bc013e3ffc870d7d30252c17
prerequisite-patch-id: 2cde5e2a788f79e4b8c858a60ec11cd120b1b97e
prerequisite-patch-id: c86d3c9047c851f45b5d46398850c9d810d82258
prerequisite-patch-id: c3c9a2d5971c3e294bbef307df3befb0ff6678fd
prerequisite-patch-id: 46edfde76690d68785bc79ce81641524dcfffb4b
prerequisite-patch-id: 013f4003b682991301e1f6e4c381b30ba7ef38c7
prerequisite-patch-id: a3d4787acbb5c0739313b5f098bfb19add947ba7
prerequisite-patch-id: 0118167889d6928ea3b7922b59cd92c629d8ee1a
prerequisite-patch-id: f04db5549c465332f7abd795b0b3ed0984ca3444
prerequisite-patch-id: e4fd4524faccfc5c605a649903acb239d6b0a1dd
prerequisite-patch-id: 46dda0c1aa2552cbd23ab02fc8478d76bc8c8e99
prerequisite-patch-id: 2119096a59fa9de3cb57d63d6175874715068121
prerequisite-patch-id: 9532ca6465e7ec842bfb9e1e515acfa1cc49e860
prerequisite-patch-id: 0be0cf33cd3fa94f694f568603c1c59a433add1b
prerequisite-patch-id: fdbf9387c4946c9c2ebcf955674e07650fcd2291
prerequisite-patch-id: 827f1fc874ddd87e0d3bd762edfad197dadf1789
prerequisite-patch-id: 8d56af8bc8c0fc1828bf58ef3f7960e448f95463
prerequisite-patch-id: 66bc7e41834694d916ce81abb35483d65edb7005
prerequisite-patch-id: fbf304f07f5939251fd931109bdc54f3990e12d5
prerequisite-patch-id: 74e497d16ff6eb7011fae616dc937b6bf8ee1687
-- 
2.53.0


