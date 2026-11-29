Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D22606A68F
	for <ath11k@archiver.kernel.org>; Sun, 29 Nov 2026 14:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VHesH7ds;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mFb/asmH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=; b=VHesH7dsBu8oFm1YuBXYQZV9X8
	tdPOQ4+o3lYb4O+q6WqllLNGyuXA+kwqbze+uW3TxPT5uXHg+i3+Jkzuchs5g5cX0gBcdqg/eOiss
	JpUZWbbbKn4buS8G3z1YWhp2fkP5AWdvQh7RU89upWjBi7m/Ki0etOCTBiuoYmAZ10mmqAsQZXdDj
	/wP/D6eVWCikM1MyUXmgykaGUZKGidxYSV5CWb8/xqSx7gonr/pxB3FRHsz63LS44YUZlrAW5KGf3
	m+dSt/NAk23ax7KRksnN1EVi7CRYFNVGPxcupUe4Fjbtsodf/f9NNVP8na6XHPoNE1zv3HtQldMNQ
	Z4wf3uKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg6p-0000000290j-1sXf;
	Sun, 29 Nov 2026 14:42:31 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg6l-000000028yH-023V
	for ath11k@lists.infradead.org;
	Sun, 29 Nov 2026 14:42:29 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c51d158acc6so362823766b.0
        for <ath11k@lists.infradead.org>; Sun, 29 Nov 2026 06:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963345; x=1796568145; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=;
        b=mFb/asmHcflGs3wFRliNoujMEln88CxIzJTmBDn+mxeJ6/MHz8U6e9GBLi8TEeXLQB
         de5pIEwxXzkU8hECoieh4ZEYbXC4gx/Td0JHKfmdBpWdWf0R3rcHMHZ1X6ZIGl93IWtJ
         1TMt62mF6wQh0aYeQAZ6qBlECGJOPOSg8xDPL80Z4/BS/r8okXEK7x47BwfSwGfitiQA
         7s8Sgs7UnrqFjlQjzidrjj/vutKVRysN9sLRPmPfNMPRsqU6hA0FzzUIVQwp2VaMNRac
         2sozA76rzAcFsE5/K6oklQG+VkTHirj+LHrHZ5OghIEvua+o7lXD0XfHK190tMdxjo9l
         6tVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963345; x=1796568145;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=;
        b=a+PPs7/rhYZChuW0ihUu76M7uvZsX/mYCRhckaCF5++uu8LlfLFlXOxzu6smNK9WhY
         lnQxSjsWkbxZZeshZvjxaMjQ8/MnFgqY3CAWgj41rNhjt49n2KJtPxO+2ya5dzyDCwv8
         oTE8IZ4zEShREGN05/EAquDxsSX7wqYNdb+MuoijT1G6yFT00YuxJ0N9DZ9W5SsnlPs2
         PE8wPGYIXhffltnMPzJrvFYrZZbUPPUM+Ol/3pqipQuF5nSiH/2cxU94u4XRsYavl1ST
         kVBhxT4qY31qCuMMzp2ZYBByO2ujfqFjtqgO+QQdmFZRy8WvvlxCDCxddDjbFbRfKG2/
         K2Yg==
X-Forwarded-Encrypted: i=1; AL+hErGe56xHHw4VnuSha7WZ++mUxBaGDg1U5EjgSY2EcUnpCKNVrnVv/KS8I0WasspkCnrdYh6GWuo=@lists.infradead.org
X-Gm-Message-State: APuU4Z8lQkj1XYbxY4wXYBLE1dm8sfOwV8zLqo8r7a+3egFOq0FVmOMF
	fAGbxd2KVqSCSQiMmDDw9JswhHtLraJ+QEC8kinZu6dj+M3AqnSqv20IzRhD1hc1Vw==
X-Gm-Gg: AZFdTZdZB9VkQDQQkbYsV79aRz6oEVEHky7MJzj+CS1gmPML7ZSVTjSBAxTfr2re76h
	S3OLgPFeLXWFX/TeCNMbwXKhSJL+eCpGwKvhsCYLRbrJXqNoe1KgzSVmjiQjcnIeLA6GdbchRhI
	AWAta1zV93yBcJnA4wKkH+AUYx0l5GkI6tGtVxQpyEvJ1hWcMUq4tC1P9/ciIgTr0AZ/GWnlDmR
	NNh1MFY8DY9sTHzzfyJ3UL1ZC79WrksR/XDvhOxfQZvqVh+sozpUc5fSK3yu0i955f5DeexS4vM
	0gIXcUs2N4UXQyXg01WvnwSp7TcIkw4chm1tUqJcSmJOUe0bOuhsN82Ipl6FyXVsCGywGCATYAk
	TsEiLYNXHcOvG074f8/v8wqKQf94wCHx8DYDeTgrAWVe8G1CFrS7z1vO7AVs5QWfGpaZEj3/St1
	yRepu9jNacf0DQzxlBK3ibuDcf3/CFPQFGLB6nqAUL9l3wYsnvjN6VF+Pq+Q1Isjcp27SmR6yRY
	EjACG8OUIFPbSeuZUzGJNjTRng954YYlBgTnn9QWOfxrMkVuYe4IbTepdK+RbkPfQTffDm4N90E
	5ls6P4JHttKytgMfYoLBS9HYtH0mRwyQkVrk3N5OWsR8F6WJIYPTdKLi0uM6Y8TavmEjh9aRGXq
	Cz8jvQaHwRqBYcK/CszayRD+fSblF3PJHvh+uq802oVl7zAz7qYswMfovvhXH1h2nTFTziib8wQ
	KmxHO6CXsjrCnT9PsLUR3gvLabMFzUUhAHpg9GzohR95a5qNbSwy/G/46dZfBS1xwSQ5pSRiPC0
	1ZH5+EJurthlB9G8gciT1U5NW7u7CT1VjHp9aiJnSP8Q7vC/6FeJUMfvie+q6phV6lN6Tp3ZVBw
	Woemr0zUHd29
X-Received: by 2002:a17:906:7fd3:b0:c2e:4292:d268 with SMTP id a640c23a62f3a-c513a5e272emr1895956766b.16.1795963344494;
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 0/3] wifi: mac80211/ath11k: AQL limits per station from its PPDUs
Date: Sun, 29 Nov 2026 15:42:16 +0100
Message-ID: <20261129144219.1443259-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_064227_078227_E4755613 
X-CRM114-Status: GOOD (  11.17  )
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

mac80211 gives every station the same AQL limits, 5 ms low and 12 ms
high. On an AP, a station the AP is the bottleneck for then keeps about
12 ms of airtime queued in the firmware, and every frame to it waits
behind that queue. What the firmware needs queued to stay busy depends
on the station: about two of its PPDUs, plus the airtime that waits for
its TX completion to be reaped.

Patch 1 lets a driver set a station's limits in mac80211. Patch 2 keeps
a single low-rate PPDU from setting the rate mac80211 estimates airtime
from, which made AQL charge the frames after it many times their
airtime. Patch 3 has ath11k set each station's limit from the length of
its PPDUs and the charge per air time it measures.

Results on an IPQ8074 AP (firmware WLAN.HK.2.12-01460) with one
station the AP is the bottleneck for, under downlink TCP load: one-way
delay of a UDP probe to the station, 3 interleaved runs each, on
OpenWrt's versions of patches 2 and 3 set to this series' limits:

                   Mbit/s   probe delay median / p99 / p99.9
  default limits    83.8      11.4 / 25.2 / 32.6 ms
  this series       83.7      10.7 / 21.1 / 24.9 ms

p99 was lower in every run (20.6-21.1 ms against 24.3-27.2 ms). The
one-way delay includes the station's own retransmissions.

The series sits on the ath11k AQL series v7 [1] and on its base, José
Ignacio Tornos Martinez's TX flow control v8 1-3 [2]. Patch 1 is for
mac80211; 2 and 3 need it.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/all/20261128234039.2255455-1-julius@bairaktaris.de/
[2] https://lore.kernel.org/all/20261021060725.242681-1-jtornosm@redhat.com/

Julius Bairaktaris (3):
  wifi: mac80211: let a driver set the AQL limits of a station
  wifi: ath11k: keep a lone low-rate PPDU from the rate given to
    mac80211
  wifi: ath11k: set the AQL limits of a station from its PPDUs

 drivers/net/wireless/ath/ath11k/core.h  |  38 +++++++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 127 +++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/dp_tx.c |   2 +-
 drivers/net/wireless/ath/ath11k/mac.c   |  47 +++++++++
 drivers/net/wireless/ath/ath11k/mac.h   |   2 +
 include/net/mac80211.h                  |  21 ++++
 net/mac80211/debugfs.c                  |  19 +++-
 net/mac80211/debugfs_sta.c              |   8 +-
 net/mac80211/sta_info.c                 |  37 +++++++
 net/mac80211/sta_info.h                 |   7 ++
 net/mac80211/tx.c                       |   4 +-
 11 files changed, 302 insertions(+), 10 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
prerequisite-message-id: <20261021060725.242681-1-jtornosm@redhat.com>
prerequisite-message-id: <20261128234039.2255455-1-julius@bairaktaris.de>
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
-- 
2.53.0


