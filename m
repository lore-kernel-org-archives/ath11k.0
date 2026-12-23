Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9DA606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 03:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=29ZC+pDW;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sr/qfWie
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IUtQieTL4v2njpd8XY1dfbM2orynoZ9uQ0Q7O0B/jDI=; b=29ZC+pDWfrxrxj
	A7h7YolSN18y1yWv+SARL4kuQulkT1XfUWCnmt+tcxABe9efFy4iRzoAnTlXCtwxrKEAgHXpm9ACv
	n+nPtyXI4+NRwtQnJVM3TVlNaBOM6YTUPx5oRKB7GbUKT0MNhG/hQEEgVFKXtxYakrtcczsC5lSw1
	blvEdXf8c+aXeEQ6w8/JeeFRzMMrUTSzZ7uX1Fd9lEDl/z1OnWNqZ0SuR1XTc5k1hJMhHZyYEisH6
	0WNpFwvD1McYxwB72ys47179clLYJdzLBBRp4jYRGhVIExRzc4hkWcCANm6EItpDBpfhCqVY7XeO3
	NgkDypAxD5rR4dBxO9xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgChI-0000000C2X6-1JUq;
	Wed, 23 Dec 2026 03:07:24 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgChB-0000000C2VV-2cYS
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 03:07:23 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so1643153a12.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 19:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797995235; x=1798600035; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IUtQieTL4v2njpd8XY1dfbM2orynoZ9uQ0Q7O0B/jDI=;
        b=sr/qfWieBDKROhk4ERCtWJG3WMYjh8CtGJlUx3PicqUsD+lsTE7cjILNwmIJ4aM5ca
         OHdF8azl2F/sNeOUjAhF4v6hC5uTjdYvz1rPv39pXr9PlbteYN8R+GIyBzmN9kcaY/UX
         lbFZqKsqzi+NxzaP/G4oA4b8NGXjxD3yZNmowoTo+31lEn5n9SzzkGUOOCu99nCJELKN
         FONcKMA8FIjNVgb1zrxN/BrJluiXVIM+BObFwOb2NWdNOIZuP2uLm95RIaUmMnkxmL5R
         b+i7rFGiPbK14kWYySkkhZ7Y/OKXNbpbmf946LSdWiu4R/LSY0uc/AliLIT+BWlFfWTV
         KegA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995235; x=1798600035;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUtQieTL4v2njpd8XY1dfbM2orynoZ9uQ0Q7O0B/jDI=;
        b=Dj8BKYGnupQuue21YyW8+hLeywEak1Z+vlkKo5Q38blW2bb9iKPLOV/7/3qlaSmc9j
         7Jzrj1LNyRYh3LC4g/dQGPjq93ww+UZaHSOe1+0sEBrmK1E1JfuPzSC5hMk+pcVIj3yB
         UbgL0DwCsjOXnI8/ccKFFb0T5hCac0PNfYTk/pKyUl/gcnIkJODqXdTp4f/iaht05S31
         JlJ+xP/Wz7CX9fNJAbJ8YxPduhJU8gtEaJ87mQGABlwuJ0+ykII7SwK1iLLmJW8F7nGe
         Yrg+TU8lLJIr3TC+PCCxPkkEBu1yYzCwZbgFZxJ6XWcX62Ir1mJR1HGftpETwJS1ub/r
         Nu8g==
X-Gm-Message-State: AB4q+uGOom1az29jZvx+lt0IAxDxmKlAjg/+afAfRTxetVHwBV7cSnrY
	nOfxzGAL6qP4I03tRp5YAaKVW/cYMpomKAynyyIlOXySpnFQtEBFEWEWaTjQT1ziVKMrhDWheww
	j6xLvf2z0
X-Gm-Gg: AZFdTZcwJ1yG8IGCWILaRAenrjGQ3n/PUfXbsCnF3eqxKc7wqngrsCDSLR3ejjeJZ8w
	pweSEM7s5t7wemf3eyGHpFoP3Ub3wny7R6Yqdxkgyf+CmkDElM6Q3J6gx2uzOwli53DgWGDzy1N
	4xrtkLZMTgjLPYD5NWz/SfbsfL3Tqj9pdsXZQpd3hKVJpkTaOU6GIewz5kTrpJ8wsJz656a83/u
	aBb4UPLW4YDtobOJtkMyuzJj3qhxZ1b5BTfWrnqP1xse5eXL+DwJEPZ5cbPnxeuSOhZcMRmcNSk
	B78h3za1KjHQyLARiRMVGQLkpogtolGvr++hMw3wO+gdfAYYN5YcZjQhjkL+AN8C/9Y9rJUK3Tw
	cG10Tcq4eaF5URS1QkmWPH/FXgedQUOoGC2XbMY8RgGBeKfWjNj7wzHaXmJlhyBGqpRgnXCsTmO
	TgKFNjze+onfkQCKjYMCb0JffJuxxs8Wshnyw+P2fiRnHgchoalCi1wbhh8AhupeD682vI5ZjRZ
	/4ImxwyXNWHOL2X2CAFFSz89FXbHXzB5fCHMnYbM7abc70PwES/JteTk64cs7nKE8bu1y07zN4F
	BNQY1Cw3GGHqGMtXKIc73qfsGdJzsOn8s4OS9GVcpnYG/8CIlLionrc57CBOb2Y+vBQCwv6NI7n
	hAnHBgr+i3KbI3bATNS5MEX9yXqG9UU0bC4t4jqA6bgSVJnE/hWKJsLKhQvFqQkaf78nscwK89O
	d7M04nFoqvLP9UJCWFFHc8a1/lDR1UF3AZ+lnlg7yz4Ddh82EvE9LVpsztlhdMVn31oDcKUuAre
	MRM7JID7Ox7v2lFoxNlHyLrTIfIiB2UkSl5O/Emf1a0daGV9AnlxIFKO8y/uUYl8Ki/rV41kGvl
	gQG8aftawepPni0a79JHa4TH2/3i5Zuwow==
X-Received: by 2002:a17:907:60ce:b0:c55:8ac5:91d with SMTP id a640c23a62f3a-c59ea80397emr264893766b.15.1797994901519;
        Tue, 22 Dec 2026 19:01:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm296571366b.40.2026.12.22.19.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: gaole.zhang@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	jeff.johnson@oss.qualcomm.com,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	hangtian.zhu@oss.qualcomm.com,
	gaolez@qti.qualcomm.com
Subject: Re: [PATCH ath-current] wifi: ath11k: fix mon_reap_timer setup/teardown mismatch
Date: Wed, 23 Dec 2026 04:01:39 +0100
Message-ID: <20261223030139.318953-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
References: <20261216093803.696747-1-gaole.zhang@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190717_676321_DEED83D3 
X-CRM114-Status: UNSURE (   9.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 17:38:03 +0800, Gaole Zhang wrote:
> mon_reap_timer is only needed by chips with rxdma1_enable=false. Move its
> initialization to ath11k_dp_pdev_alloc(), before any RX pdev allocation
> can fail, and guard it with the rxdma1_enable check.

I had a patch for the same bug (14/14 of my RX fixes v4), and drop it in
favour of yours.

On chips with rxdma1_enable=false two paths still delete the timer before
it is set up. My patch had the same gap:

- ath11k_pci_remove() before the firmware is ready runs
  ath11k_dp_pdev_free() without ath11k_dp_pdev_alloc().
- A suspend between ath11k_mac_allocate() and ath11k_dp_pdev_alloc()
  deletes it in ath11k_dp_rx_pktlog_stop().

Both give a CONFIG_DEBUG_OBJECTS_TIMERS report in a KUnit test with your
patch applied. timer_setup() in ath11k_core_alloc(), next to
rx_replenish_retry, closes them. Do you want to take that into your patch,
or shall I send it on top?

Julius

