Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A31606A336
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yakyM2Xz;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=g1IqUTb8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+S8Wx1o6csWVP41xnftUT3Ynxd5U2IrMtnu/qMmeLDM=; b=yakyM2Xzu4vS7wyQHMQ0mGpHXF
	yYYiRC45pMKEMRdlVLwRpYKUpecygcSV0K/Ils/AFy4aWUU1pohi+a6e5eD/VLa0n7lhs9FAkN9gG
	FVMapiEzBl922hpUIcDojcuGm2gNQq71H+Rpii9/YdTvxTlWSFAxkv0iZ1RoXwp5AR/AA2TbNE+jp
	dwgFrRKx0hvKMKzdNIJG9cAZix1ZJCgOd8kcAbWw1oGHbII2O8JZX07KpQ3r8n4oo4LRbbdDAaFa2
	T6YwLPx6iaQ/o5YeP9VToVxGA0IXJo5NGh+o9gWnX2VhtV687bvYCffUmDoWdasmolO4AK++bgT/b
	KEofssWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG7I-0000000CdXZ-2ha5;
	Wed, 23 Dec 2026 06:46:28 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG71-0000000CdVe-2zKo
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:46:27 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c59a3761303so250032366b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008370; x=1798613170; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+S8Wx1o6csWVP41xnftUT3Ynxd5U2IrMtnu/qMmeLDM=;
        b=g1IqUTb84a7O9zPsbi0/aqiaBHAL7YngejSVrzmY894YRjTc3RNhwCHm4z0S6nSdGQ
         rneH7hhz1xlAOAtu206pyrMNtehCTz1e6j3qLjnErZ+0c0N4p+tcJcPw/K3OEB9lP0Er
         YpxiuKdvAXSCI3qTbvAqMR3AhstuhQYZuanlqlWvDNgGvgegMqi0ZygKOb+ZELimOEs0
         6r3XkbwaP3H7FvdVe6TRwK+d9dGtbc8SuBpKDz3Xpl5wOtIouEydgI39o5TuJ0Hn6Jzc
         NwqIyiPrYe0RfUX17c8zi8bFSwQM9fXEIb18xGjEqUDdfj7TpyLrMzsyN1a73hTPTnkA
         pH6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008370; x=1798613170;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+S8Wx1o6csWVP41xnftUT3Ynxd5U2IrMtnu/qMmeLDM=;
        b=0xgfpop5qwuLWbLmQcGDkaJWF6T7CYqBpLPkcYFhgOBprB8F0yBAARNcq58OSy1YUz
         O/hNH20I4tdDT+NaRCLV+G/5tQXhQ/aD++GsJMsHZdcls6qjGlNwjwiMrCilCAuIY33S
         15ILMCV1hf5Fw8DexfeLA6DmtqaxwCQY3qWdIwo8qlNHsyQ+vURLlrLDr95rmKmSssRz
         OdR7Uz/9UvbitTBmqlOvlpjHcaQxpmUyHpwhg5XkPuuzb+EPyfQrfX3dqeCGzi9gfj9g
         8eNtAx3bEm5Y2GR8bYUANdSS64ixvNvhQSwUI5a/oMl6bLbupzd3TQ7LSplBFL/DN3Ck
         Rz4A==
X-Forwarded-Encrypted: i=1; AL+hErHFCxpOU4YSzcoMf+pgGyn5JC5mNiIPYGLmmiP8zkGdk9UuR/hB0kMMJQoEH8yomlpVLB6zZKU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHYSBhWk5v6+RJ4P66Xi8v6anycwJC9gBruaWvEjx/O/Cp+cDh6
	lcww5Ie64LJ5yEhFLtBlr56NbfSBPOgjJZxhCJbSL9HT3Posir7hHeMZMiHUVvfLZg==
X-Gm-Gg: AZFdTZc9UjRkvXuoIuGchqAiiOxnBX5EFhfxer9ePAPjx/hBwcxQdSlG4mHWntl6MO3
	DdcfM+yNFT6GWvnvwEqtkEB8xxt652f8tSxVMiKnHPLuMS0+7d/tzJN0DLIpXEbBNS/JOQDy+7B
	H6Z3591vWVPwb5WDVr6CoCjybEdKXcpVp+H61hzrgCEMdNieDtuZZlSrDqij83qe45kEDdyGM2G
	EQ8oTkI7vEoUx0/yz/r9vRNlADlW3OzOwH9yqS5kpCMp9i9x03DAawrjQGReToMxYh5m6KFwwMR
	5phKqJ+xUp/QqBvWfT2ks2sNGaDHhuLU7oXxoKxwab+LxTaDabs2XGDSYbiy0H1rIIrw59rgc/S
	8mZcdsmh07ASjH2C+TDwFYRjcsumRxwvbBxjSM7tcwM8hsMCSI1Qa/wgelS/z+lpcG0ktuEY9Kh
	XlGJ4jtePkbqWXu57i4rf+yxwnClfG7U1KzuJtqKgjPtkKPHPQb7B3NktU8G5+In8+vGARja6Pp
	2j4vfQxucoJRuJ5+CkyIaBSfVjrw1mDaHtMB6wz9rXzeE+fo3Pwr6OpWloLasoQYaqtNv3Brmf1
	f3joiEPfv93y1rylzz1jU58m3ERrDiY/nJM0GigiREIkOb2QruFLWt6GpAN8WgRigS3LvyVimRJ
	IA7bCnh1Om3kEwd95h/+Yyf5dXDx5VuYNiShq/wN903L5FS3Ue4t1rQm6/dvqQMhBb1pk0kh5O1
	1ryuVtKmpkHpdSzDTrSRB89/gT4ARw43cgW3sW6ye/Jl2cIL8ikqS/KrHD5Hccgti+RDinlOyKj
	3MZewfvDcR70d8kd/5aemR2q/U8ulRisJkav0mNHYAKbsRN8zTuHT8VXa+UHzKaKqzP7AqTqSCj
	lc3DF8q2wWAqEuPuS8/wLxoktWv7XAdatA==
X-Received: by 2002:a17:907:3e99:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c59ea7d3b51mr348396866b.9.1798008369746;
        Tue, 22 Dec 2026 22:46:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 0/4] wifi: mac80211: hardware group keys for AP_VLAN interfaces
Date: Wed, 23 Dec 2026 07:46:04 +0100
Message-ID: <cover.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224611_826880_64AC48D9 
X-CRM114-Status: GOOD (  11.12  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The group frames of an AP_VLAN are encrypted in software, because mac80211
has no way to give their keys to a driver. With the keys in hardware,
multicast to one VLAN on an IPQ8074 access point (ath11k) takes 15 % fewer
CPU cycles per frame with 1316 byte frames, and 18 % fewer with 200 bytes.
All cores together are 3.9 % busy instead of 4.9 %, and 5.0 % instead of
6.3 %. Patch 3 has the setup.

Patches 1 and 2 fix what I ran into on the way: an AP_VLAN that is opened
before its AP does not get the encapsulation offload, and a driver that
once left a group key to software is not offered the next one. They stand
on their own. Patch 3 adds the API and patch 4 its first user, ath11k.

Patch 4 needs "wifi: ath11k: support AP_VLAN, and encapsulation offload
beyond it" [1], which is for ath-next. If patches 1 to 3 are taken first,
patch 4 can follow through ath-next.

[1] https://lore.kernel.org/r/cover.1797994692.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (4):
  wifi: mac80211: use the encap offload on AP_VLANs opened before the AP
  wifi: mac80211: offer a group key to the driver after one used in
    software
  wifi: mac80211: let drivers encrypt the group frames of AP_VLANs
  wifi: ath11k: encrypt the group frames of AP_VLANs in hardware

 drivers/net/wireless/ath/ath11k/core.h  |  8 +++
 drivers/net/wireless/ath/ath11k/dp.h    |  6 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c | 45 +++++++++++---
 drivers/net/wireless/ath/ath11k/mac.c   | 79 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/wmi.c   |  7 +++
 drivers/net/wireless/ath/ath11k/wmi.h   |  4 ++
 include/net/mac80211.h                  | 12 ++++
 net/mac80211/cfg.c                      |  4 +-
 net/mac80211/debugfs.c                  |  1 +
 net/mac80211/ieee80211_i.h              |  1 +
 net/mac80211/iface.c                    |  2 +-
 net/mac80211/key.c                      | 18 +++++-
 net/mac80211/tx.c                       | 29 +++++++--
 13 files changed, 196 insertions(+), 20 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
prerequisite-message-id: <cover.1797994692.git.julius@bairaktaris.de>
-- 
2.53.0


