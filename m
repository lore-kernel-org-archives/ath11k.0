Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00091606A322
	for <ath11k@archiver.kernel.org>; Fri,  4 Dec 2026 18:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o52zMYWf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWexGLZd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=; b=o52zMYWf6nHARCoAENzKUpztYm
	YpzAFNHShc/XC8XiazHwbXK0vFnpWCM4pGdWFwjauwsx+wxTmtAJUZkjkzGJzCWB18AR07Ekxo8AM
	vexJlPt7srg8Gr6ST2ZGxz92rCZEAGPRJtiZZMjVFf4oWu7NUfSnJHye9URo0/HaUjE5KW9tGP4wE
	ZzfjYqtXFH6sa6j7n81jh+aTgg5iUmneYQitp8k+YyKkfuJr+wAL+IEohCeECk/O8Ovt6XXnpiBmT
	Ec9BHiR7RCZBqSxwYoXrRVeQDlieAPc8X8sRx7CgNT91KIc47jHZ5DQRINF+NfhTTpA9RS+4Qgj1y
	Rb/JGQNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYOC-00000001DME-1OKv;
	Fri, 04 Dec 2026 18:52:12 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYNQ-00000001DJ5-1rH7
	for ath11k@lists.infradead.org;
	Fri, 04 Dec 2026 18:52:09 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38747f42472so2081622eec.0
        for <ath11k@lists.infradead.org>; Fri, 04 Dec 2026 10:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410283; x=1797015083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=;
        b=dWexGLZdo4CiZJ7O3TqgoKlq/1SDkVgRRz1eu3wOzAMLrOw3d5U1f1FzbR53pyn+t5
         VAM8J2FCue+qTD4/0UFxp5vAKcZgZ5T4BDtNk5B7Qjb3KezR7Rsv+jZ2BV2eZLSj43tc
         G25FimLvZ0R5fC/MX2M9jiuOza2bzNjamCBTtt1oIhP99rofxBzQxO7upcVwa0Y3nAPu
         9ttpLUQwd/pWKIT7Xx5c4k/mHuUM7iubqq2kssqk/J/pNxe3NdyCkw8rF7v2ZTJkFWNo
         6y7hhw8RZCeNi12xOLaWataiwcPUO0fXBDfxcuns6PqeuCCyZJ5sqm1dKxtjf8JEOQQY
         cyHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410283; x=1797015083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/k6TO+PW87M89qc4/im/+kbSca9GMVJc6Jova6ZzuM=;
        b=icnXY2lNOWQYl/fSNf6itOjcbH6HShyTeaTRgwLPB5/bBd59AJNaouO1mzZCMQ8Be9
         CCkQ8wUDO3dED0qOZqoWsLXQW50KT8pde8BUafH8CIfH12wctuWzBgJmZfGp8DFgMEeC
         85aizWp5kKghdizUkFhnsCKB3BD7jD1iWVwp2pGGPmtQJ5Jxe7LkQHJ6zLsIpGh20s/7
         2ianac2pzVT2h/Qp6bCHsa9bZWeT9JAmMcflSyjnyx6KXeT5npEWnh5ra8ggArNg8/gd
         Eu8FcOUQGFllcmqxhFYjwE/VGsdZBrZ6EFSaw4+Rw4UWlF9hMJaexzqUcSSRF50OB1fG
         WIoQ==
X-Forwarded-Encrypted: i=1; AL+hErG7I4E3S+cmINpwEtRifhan8tU9FSDnqyF/77s2lAoO4uQPdyAUCK+1mkgmmB6W8plv0drPYg4=@lists.infradead.org
X-Gm-Message-State: AB4q+uF9eftgVzZ/DPZfv8p1W7zyhZnO4UEgzay5UDLUY+hhGDYaDujH
	k16Tgl4zQKzteTZSzFA/KCS5zAapXWV7ktv1RRrVmraeXcIDwHXFKoP9
X-Gm-Gg: AZFdTZeirdEn/QT5LL0twhQKgAJTRMN/BD2a8vdCSxOeJvPzS5YV/ej226qvSSCqe6m
	/GlGb3+r49mL9eF/cYDIVWWe1H8PJ3/W+9AlITg/db1p8wTjE7JNhpyNeirBRCnkcQ/qr47rMT0
	FeDysddyQvTjCy8qXcasInhU7M2vTDJ+Z7Jw2M7f4zDd5JCYQ07ycEFY9DUYNnsh/Irq/NjXXB9
	sBLh2ODoP0TJBivJetmgq/qFyMH1Ep9vXtla4FYOd9AbArY8g8huTjHqaCTUrQE4q5b5OD01Bfs
	CFwQcNHOxHhuamsMDIE7nuXA2oS7jAXa6+T98u474LUL1s15BX8PuoLLhBIsjl328zmXp1Peedk
	WhE9Cv4j+BnTKftUYpBIYax2zyoKL2zMZUkWS0HCfk8z4c4DOWUCXF8MdCno3CuWmjBVqvUllCY
	M0h/82YhPM4PSegg7UfjlvBTbvKJubSns50MNwwhcVkoxdqGafQvgUV0ENUPHH7HP8b783L1Wpx
	kZlPlPxZmgxHKwU0G5surcfLQMB8tns7ayXgRByunLgCRsPJEtO0qkrRmGdS5QPR9UOL+oKsABE
	cnwZXLZHs/a5NM376g19NDgHO04afkidquUy7lxuwgmwog4TIlXAAfybnZTD2x44cII=
X-Received: by 2002:a05:7301:5f8a:b0:387:4e3b:1f69 with SMTP id 5a478bee46e88-38752139c13mr3507412eec.14.1796410283222;
        Fri, 04 Dec 2026 10:51:23 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm10055587eec.20.2026.12.04.10.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:51:22 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath11k: Hold the ring lock when returning a monitor link descriptor
Date: Fri,  4 Dec 2026 10:51:20 -0800
Message-Id: <20261204185120.1688129-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_105152_870938_DF3AB002 
X-CRM114-Status: GOOD (  13.93  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_rx_monitor_link_desc_return() writes an entry into a source
ring with ath11k_hal_srng_access_begin(),
ath11k_hal_srng_src_get_next_entry() and ath11k_hal_srng_access_end().
All three assert with lockdep_assert_held() that srng->lock is held, but
this function never takes it. On chips with rxdma1_enable (IPQ8074,
IPQ6018, QCN9074, IPQ5018) it is called for every link descriptor in
monitor mode, so a kernel with lockdep warns three times per call.

The ring it uses there, rxdma_mon_desc_ring, is only written by the
monitor path under pmon->mon_lock, so this is not a data race today.
The function would also pick wbm_desc_rel_ring on chips without
rxdma1, and that ring is shared with ath11k_dp_rx_link_desc_return(),
which takes srng->lock. No current caller reaches that branch.

Take srng->lock around the ring access, as
ath11k_dp_rx_link_desc_return() and ath11k_dp_link_desc_setup() do. Each
ring has its own lock class, so nesting it under the destination ring
lock held by the callers does not trigger lockdep.

The missing lock was found by a static check that turns lockdep
assertions into Clang context-analysis requirements on the callers.
Compile tested only.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    A lockdep_assert_held() at the start of a function is turned into a Clang
    context-analysis requirement (__must_hold) on that function, and Clang 23
    with CONFIG_WARN_CONTEXT_ANALYSIS then checks every caller. No LLM was
    involved in finding the bug. The patch and changelog were drafted with
    Claude Opus 5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not seen the warning myself.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..e3844bfb0dd5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4542,7 +4542,7 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 {
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_srng *dp_srng;
-	void *hal_srng;
+	struct hal_srng *hal_srng;
 	void *src_srng_desc;
 	int ret = 0;
 
@@ -4554,6 +4554,8 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 		hal_srng = &ar->ab->hal.srng_list[dp_srng->ring_id];
 	}
 
+	spin_lock_bh(&hal_srng->lock);
+
 	ath11k_hal_srng_access_begin(ar->ab, hal_srng);
 
 	src_srng_desc = ath11k_hal_srng_src_get_next_entry(ar->ab, hal_srng);
@@ -4569,6 +4571,9 @@ int ath11k_dp_rx_monitor_link_desc_return(struct ath11k *ar,
 	}
 
 	ath11k_hal_srng_access_end(ar->ab, hal_srng);
+
+	spin_unlock_bh(&hal_srng->lock);
+
 	return ret;
 }
 
-- 
2.25.1


