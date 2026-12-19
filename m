Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83807606A336
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AHYhVesa;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yz7oHV1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZWd3HJO+A0I10uC2N8DkFoKtPdpZbL/xOAkYrqaSbso=; b=AHYhVesazf+VtqF+36yfGoZE+7
	YFPF3ja2493WwG2Tx+70UXc7xOf8eAwcLOH9H3Kgv/1aaGZk5iVXP3+mjm/nEt9K/+y/5sGLTLThi
	L+ee3K4uLbY+P6DSNrOYMjibhq9XrP+iAgGxUutTNMZp1aIxQjTYCyQ9bRbWa41elIv2V9jHwjnF3
	+I7r6EhPPir5oHzFN1Z1bUIyNa9dnYWrd2KBUq6u/yUL7mrZKOLPlF33tpjW0s7RUUHOj7sBi/g5K
	4P1E14/FqRANNKuTgnWxFS5WBl92q6ZlYWwPYr51Y4aMZ59+EgRCXglk35WLv7+TZgsnI+T911TDc
	4Jamv/Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAR-00000003oBE-21on;
	Sat, 19 Dec 2026 00:19:19 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAN-00000003o9Q-2JX1
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:17 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2858587a12.3
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639553; x=1798244353; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZWd3HJO+A0I10uC2N8DkFoKtPdpZbL/xOAkYrqaSbso=;
        b=yz7oHV1h2oeBzsQTqpN3aZsXAMEZv4ecpYdV5av5Gl4nxrw0O6MwQCmG4sfqqGUrDx
         woA0Iwxa64O0/Vh1WmD115ddBO8uMRsfRFPZA2Nb6MqcdpDlHa6jP69a8SRluxYghNn5
         nKGKHpxxOkmTp6LJtdtHvsGLjoLnJ1zN+XPk4PEj7O1mAKbMk7ebT06uSJozSz2JXOZ9
         bQtbt3+9zwtwnUSMu36KqHhvrHipVuGPSLwtWqsKeFzQAayJrp+hx1lOLOqCCS4ggFZE
         zAMcMCELQSask1t9NGzP+oCt59jskXQgbi7xA1j9aZlwZgi8PonGxcBOuGFyKKoVS7/E
         S0Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639553; x=1798244353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZWd3HJO+A0I10uC2N8DkFoKtPdpZbL/xOAkYrqaSbso=;
        b=P9gldkd8fQoGV4WSimijVt3V8kyYTzB2GRRRhDy96cf55/pNQN3EkDZhODCdCFos+v
         O12FhM8f5yhiaznnXOzRQA9J8kdvT+fSrjOdb5UuX0WZ3gVjda3YZV09QrBVURtOLQdJ
         4WR8tqC73SDhVOFGKewmIXiALAPcv56KbYtYxDDs1HY2ibHQf4uZuYLgk57+CxZXGNa5
         AJeuJxf/ynelylFFWISxHvaQd7Tx+s+cuglrbAWLIRwlzjmISLmhP/LBEXJMwoXjm917
         h7b+GEV5EtwciHjDequ60sVdGzNFlHTTXuEZB6p/2Vkv0hNQ5zi/qyNaknBriRN+BaRB
         a1SA==
X-Forwarded-Encrypted: i=1; AL+hErFKWYNQe4aPsHgMHvb+QAbvR+P4EyFn7PUla56AVwqSkpinkgyftX60C1kqoqJubonHHIA5x4M=@lists.infradead.org
X-Gm-Message-State: AB4q+uGDb7vcI4lWeyDAeEwnInBj9QNaXhm/C1yznHyHRGyV0uVoW1IC
	7SvXullxCzJnCC1vCVdY8QUm/21X90xk/PC9I3sfqorK/wK8cu5r7w0YG4QfrkmNcA==
X-Gm-Gg: AZFdTZco4+jwjEe/yk89uOZmERXALxX8RH8tu4Ar25Ns4mjRt7adSLDXx8BtbSVurul
	cxzQZT5ppkKdcyBLl692d/KqyUGEmM8SnJbBDUG2/kGPDwEMkdNeL8Ye+nAEHBD/k/RQgJcES0I
	NtjYcbuVLMaSk+Bof4zMCk2fLgdXXn4Kl6bzrSp8iDU6bC/EaoDAZCGWeyRKs2lyktUbkfMlm3X
	kmxJzJ89X/JB7+8DzApeXk1MpaGa+9w80VWKXcqoc/ymRnvXCPgVErBt9wGDYHvd5yFrS7+/C8w
	EkS+ScWHhovj0UhT0BU88eLNq9kf/styWpLK/1z2CR89sW6jLx4/JM1Du6kMdu37OnvpiGgSgCM
	Ix8V7E7XNi31U22Dk0c5djGprvPNQwwm1qe5aY2kWP5xYiGmszciONCO0rlchCdoLVo1k76m57d
	RnLnixwXmMduGJR7N3rHKK+yF3VUBjlYkcqeKIPF6jIqAoK6hEsIZGvjXkVrwRPfS4dB0c49CKQ
	bLAN8fVkm8Zo1TJTFjlrBnpm2Q6Iwi0KE0XMbRArCanqpb4DsHsTVW2cyUz/lN3f7ioUXF3RA/e
	FYnfN3qYcwipTClIG9Raw8C1iLO8VylRwxC/0Jva+kcjX1yxc1vksesydL51WzIKXjJ6uZ34wdF
	lQBBh28wzZ0HHK8CIvE/hqSdMmMjc6R+k8hsyVIaxqo7MPPxX4jbGSzCI8OLSTAK4llbB6HBWOP
	9P/6dIRRmZxmf5u9ZTP3VFUS4rwIzO9nHoJaOWiO4YF2ZrdhfFWiGO0K1hqhexnbDJb2k/0AWN6
	uPhzX89CinG+9fcxGnNHQNY+4QrWQQufTmI8C//fIvJm4ygaGEdcHGWvYo4DkdsvoMNFaVKUSGW
	GuWTgmT7KUIjuVxOXsem3mDJSMqb0SCRKA==
X-Received: by 2002:a05:6402:cd8d:20b0:6b7:749:4bff with SMTP id 4fb4d7f45d1cf-6ccafd4ef36mr1778968a12.26.1797639553219;
        Fri, 18 Dec 2026 16:19:13 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 0/8] wifi: mac80211: TSO and SG for encap offload, and the TID of 802.3 RX frames
Date: Sat, 19 Dec 2026 01:19:03 +0100
Message-ID: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161915_642742_9FC38379 
X-CRM114-Status: GOOD (  15.36  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 5 lets a driver offer TSO and scatter-gather on the netdevs that
send with 802.3 encap offload, without offering them on the 802.11
path. ath11k uses it in a series for ath-next that lets the TCL segment
TCP batches, which depends on this patch. Patches 1 to 4 fix the AQL
airtime estimate, which patch 5 uses to segment a GSO frame for a slow
station.

Patches 6 to 8 count frames received in 802.3 format on their TID: the
802.3 receive path counted all of them on TID 0. Patch 6 takes the TID
from skb->priority, where ieee80211_parse_qos() puts it on the native
path; 7 and 8 set it in ath11k and ath12k.

What the fixes for released code change:

- Patch 1: a station that sends at a low rate to an mt76x0, mt76x2 or
  mt7603 radio, which compute RX airtime over a whole A-MPDU, is
  charged a fraction of its airtime and gets more than its share under
  airtime fairness. Found by the hosted Sashiko review of v1.
- Patch 2: every VO frame an AQL driver (mt76, ath10k) sends at an HT
  or later rate is charged less than its airtime, so the VO queue holds
  more than the AQL limit. Found by an LLM review (Claude).
- Patch 3: an estimate of 65536 us or more is charged modulo 65536 us.
  Without patch 5 that takes an A-MSDU of about 8 KB to a station whose
  last rate is 1 Mbit/s. Found by an LLM review (Claude).
- Patch 4: on an MLD vif, AQL estimates with band 0. On a wiphy without
  2.4 GHz a station whose rate the driver reports only as rate_info is
  charged 4 us per frame, and on one with 2.4 GHz a legacy rate index
  is looked up in the 2.4 GHz table. Found by the hosted Sashiko review
  of v2.
- Patch 6: the per-TID RX MSDU counters of a station count every 802.3
  frame on TID 0. With patch 6 alone, mt76 frames count on their TID,
  since mt76 already sets skb->priority. Found reading the 802.3
  receive path.

None of them touches memory safety.

Tests, on x86_64:
- A KUnit test of airtime.c, of the encap TX path and of the 802.3 RX
  path (not part of this series), 3 runs each of wireless-next and v4.
  wireless-next fails 10 of its 14 cases (2 more need the fields of
  patch 5), among them an 802.3 frame with skb->priority 5 or 7, which
  it counts on TID 0. v4 passes all 16: priority 5 and 7 count on their
  TID, and 0, 9 and 259 on TID 0.
- mac80211_hwsim in QEMU with a local change that sets encap offload
  and encap_netdev_features (not part of this series): a netdev created
  as station, changed to mesh point and joined to a mesh, TCP for 5 s.
  No GSO frame reaches its ndo_start_xmit and nothing warns, in 2 of 2
  runs. A P2P client netdev has TSO and SG.
- W=1 builds of each patch for x86_64 (gcc) and arm64 (clang 21), with
  no warnings.

Changes in v4:
- Patches 6 to 8: the driver passes the TID in skb->priority instead
  of a new field in struct ieee80211_rx_status, so one field carries
  the TID of a received frame on both receive paths. It is the field
  ieee80211_parse_qos() sets on the native path, mt76 already sets for
  802.3 frames, and Felix's RFC "wifi: mac80211: learn MSCS flows on
  receive" reads on the 802.3 path. A non-QoS Data frame now counts on
  TID 0, where v3 counted it in msdu[IEEE80211_NUM_TIDS].
- Rebased onto wireless-next f5a117028015.
Details below the --- of each patch.

Changes in v3:
- New patch 4. Found by the hosted Sashiko review of v2.
- Patch 5 (v2 4/7): segment in ieee80211_tx_skb_fixup() only when
  netif_needs_gso() says so. Found by the hosted Sashiko review of v2.
  With AQL, segment a GSO frame without a station (group addressed),
  and accept only TCP segmentation in encap_netdev_features. Found by
  an LLM review (Claude).

v3: https://lore.kernel.org/all/20261206213433.2093409-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122134228.956044-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (8):
  wifi: mac80211: compute the airtime estimate in 64 bits
  wifi: mac80211: use the ampdu argument of
    ieee80211_calc_expected_tx_airtime()
  wifi: mac80211: clamp the AQL airtime estimate before narrowing it
  wifi: mac80211: need the band only for a legacy rate in the AQL
    estimate
  wifi: mac80211: advertise TSO and SG for encap offloaded frames
  wifi: mac80211: take the TID of an 802.3 frame from the driver
  wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
  wifi: ath12k: pass the TID of a received 802.3 frame to mac80211

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 15 +++-
 drivers/net/wireless/ath/ath11k/hw.c          | 25 +++++++
 drivers/net/wireless/ath/ath11k/hw.h          |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  4 +
 drivers/net/wireless/ath/ath12k/hal.h         |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 ++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  9 +++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  9 +++
 include/net/mac80211.h                        | 25 ++++++-
 net/mac80211/airtime.c                        | 61 +++++++++++-----
 net/mac80211/iface.c                          | 28 +++++++
 net/mac80211/main.c                           |  8 +-
 net/mac80211/rx.c                             |  5 ++
 net/mac80211/tx.c                             | 73 ++++++++++++++++++-
 14 files changed, 247 insertions(+), 25 deletions(-)


base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
-- 
2.53.0


