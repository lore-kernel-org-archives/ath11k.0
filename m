Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CD1606A331
	for <ath11k@archiver.kernel.org>; Fri, 11 Dec 2026 12:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TkpVi4O3;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ijAhIhAP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xY36GGi7iTh9uAFFDv0IsBv3lYJC3wPR0VRpIpDtyKk=; b=TkpVi4O3X7ZfNErbJXtqL0mmo0
	jCQLqeVyWcp+ptJiW9Y0owaVEQJzJ2d3VXhLxrmWmZSbvCdF2PM87MAa+pYEvQ/wdYY9/QfOCBLDI
	Otc1QCYcsod0A9RJLWKDfOn1Va1m3aJyeVa7iE6tUR93tLJ9tjKxwPAhKgZZ/tn8/sFDjat515nw0
	vis5AEB/CQZMXXVYx18QwBTT8fAA6ngWnXm4hPK7j2ul3Ex8VkBvXwIcuW+j1f+MHNirfmibBu/NU
	WyM5zta8J1Ku+h84/7Mlp8y7UNS1Z2Mt4DAZ4SwzfE6v9qGaDPQuetfq6+LlmK/A4o/T3UyMc3B+1
	1mj8KS4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc046-00000000jHJ-21m4;
	Fri, 11 Dec 2026 12:49:34 +0000
Received: from mail.simonwunderlich.de ([2a01:4f8:c17:e8c0::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc041-00000000jD7-3474;
	Fri, 11 Dec 2026 12:49:32 +0000
Received: by mail.simonwunderlich.de (Postfix) id 8C142FA039;
	Fri, 11 Dec 2026 13:49:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796993360;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xY36GGi7iTh9uAFFDv0IsBv3lYJC3wPR0VRpIpDtyKk=;
	b=ijAhIhAP78wutQlPEWT35kqx0hsU7CWCZUPmwiGSl9E7mFCQWBXtHL/HYWeQ6klSjyQf7G
	L/510koxXiya/A5nCgYMXSU8Sb+jc8L/djar0Tpf8lYdTiKtb/3y4DctNfDSwzIE1eZMzZ
	cP8c5WpcDjBJ36F/EECy9Ni5TOJyaaQF2a9CEHEG9Dom2frHjmI1RNwHGxJH/R8P56vinD
	Ll/fUls4Jjr8kTEidEgsygc5RQnw9a1oBksvIpWFx8igHoswYCtT9hrab+or3GZ6bntuMu
	7pVDtD6VV+KGgpqOSdYBizet2+S88wOlqPzv4l4+m0se3soVp/xs/K9QvaFX1A==
From: Benjamin Koerner <bk@simonwunderlich.de>
Subject: [PATCH RFC mt76-next v2 0/2] wifi: mt76: mt7996: spectrum scan /
 IQ capture support
Date: Fri, 11 Dec 2026 13:49:03 +0100
Message-Id: <20261211-spectrum-scan-v2-0-7026ec84466e@simonwunderlich.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAD/xG2sC/12Oyw6CMBBFf4XM2hpaEB8rExM/wK1h0ZZBaqSQD
 iCG8O+2defy3pl7chYgdAYJTskCDidDprM+iE0CupH2gcxUPoNIRcF5Khj1qAc3toy0tCw/CoE
 HlaljXYDf9A5rM0feHW7XS9IO+4JZnAcof2ca1dMTAjMMlCRkykmrm1CF91A3hobOfaLWxCMtG
 og0/zOYOOOsUjzjIkOtcXcm03b2PdoK3cvoZlshlOu6fgEv9NIw6wAAAA==
X-Change-ID: 20261102-spectrum-scan-4922e8b3b9f6
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 ath10k@lists.infradead.org, ath11k@lists.infradead.org, 
 sw@simonwunderlich.de, se@simonwunderlich.de, 
 Benjamin Koerner <bk@simonwunderlich.de>, 
 Harshal Gohel <hg@simonwunderlich.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796993345; l=4036;
 i=bk@simonwunderlich.de; s=20261103; h=from:subject:message-id;
 bh=7VN8FSuR5Z0yzciL9oHW5v6xMJx8Ii7gSyNTBgys5u8=;
 b=wBMoN9O7OE2xhKbB8XNveHcVzt1NR5MzvGbBoCj/Hc55I1wgkPsCOqQ54NOnIgFbhtZDhwQn4
 spr/KAY6HhSAANkwTqKXzdMUyAu5FGo5VFVluf9tqboqKRHvSnKUxNu
X-Developer-Key: i=bk@simonwunderlich.de; a=ed25519;
 pk=Dd/DPZ82OeVumY2cEyhZKmp8gPSUlDQq4ZNsviCZcss=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_044930_516882_ACECAC71 
X-CRM114-Status: GOOD (  16.62  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware for mt7996 wifi chips can capture baseband IQ samples using
the SPECTRUM UNI command (0x30). The mt7996 driver doesn't make use of
it yet.

Similar information is exported by ath wlan driver family through their
spectral scan feature. Unlike mt7996, the ath firmware doesn't provide
IQ samples but already the result of an FFT.

The first patch makes the TLV-based format for spectrum capture data
reusable by moving it to a separate header file.

The second patch then implements the spectrum scan / IQ capture feature
for mt7996 (reusing the TLV-based format originating from ath). This
feature is exposed via debugfs.

This patch has been tested on a board using the MT7988A SoC and MT7996
Wi-Fi chip with a recent OpenWrt kernel (backporting took place as
necessary). However, the patch should just work fine in the normal
kernel tree.

The captured data are raw I/Q values. To get actual spectrum data, an
FFT can be performed in userspace. For that purpose, FFT_eval is updated
alongside this series' development at
https://github.com/simonwunderlich/FFT_eval/pull/25.

As this is my first patch submission to the Linux kernel, I am very
glad for any feedback in order to improve this patch.

Thank you very much!

---
Changes in v2:
- Share TLV definitions with ath spectral scan.
- Set gain dB value (according to list of possible dB values) instead of
  using names `auto`/`high`/`mid`/`low`. Also make `auto` gain
  inaccessible as there is no way to know the real gain dB value which
  makes the captured data impossible to accurately evaluate.
- Allocate buffer for capture header and data. Emit whole capture
  including header and data using singular relay_write().
- Fix varous warnings by Sashiko. Notably, don't stop on MT76_RESET
  which fixes capture randomly stopping while running an iw scan.
- Link to v1: https://patch.msgid.link/20261204-spectrum-scan-v1-1-db13123ecce5@simonwunderlich.de

To: Jeff Johnson <jjohnson@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Toke Høiland-Jørgensen <toke@toke.dk>
To: Johannes Berg <johannes@sipsolutions.net>
To: Felix Fietkau <nbd@nbd.name>
To: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>
To: Shayne Chen <shayne.chen@mediatek.com>
To: Sean Wang <sean.wang@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org
Cc: linux-wireless@vger.kernel.org
Cc: ath10k@lists.infradead.org
Cc: ath11k@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org

---
Benjamin Koerner (2):
      wifi: make ath spectrum capture format reusable
      wifi: mt76: mt7996: implement spectrum scan / IQ capture support

 MAINTAINERS                                        |   2 +
 drivers/net/wireless/ath/ath10k/spectral.c         |   4 +-
 drivers/net/wireless/ath/ath11k/spectral.c         |   4 +-
 drivers/net/wireless/ath/ath9k/common-spectral.c   |  14 +-
 drivers/net/wireless/ath/ath9k/debug.h             |   2 +-
 drivers/net/wireless/ath/spectral_common.h         |  31 +-
 .../net/wireless/mediatek/mt76/mt76_connac_mcu.h   |   2 +
 drivers/net/wireless/mediatek/mt76/mt7996/Makefile |   2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/init.c   |   4 +
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.c    | 351 +++++++++++
 drivers/net/wireless/mediatek/mt76/mt7996/mcu.h    |  95 +++
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h | 119 ++++
 .../net/wireless/mediatek/mt76/mt7996/spectrum.c   | 666 +++++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7996/spectrum.h   |  76 +++
 include/net/spectrum.h                             |  25 +
 15 files changed, 1359 insertions(+), 38 deletions(-)
---
base-commit: 07b9638ec2cb817327f1ef13e1cb1e5e56de743d
change-id: 20261102-spectrum-scan-4922e8b3b9f6

Best regards,
--  
Benjamin Koerner <bk@simonwunderlich.de>


