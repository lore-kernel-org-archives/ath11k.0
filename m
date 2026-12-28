Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC593606A335
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 17:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QStINwuA;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fzTyIZTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=; b=QStINwuApO4pfo
	5ULlqYQ0rUZpQ+/Yodv/ow2VHLGIWqc62s32OJ6Q9k9tw8whdXfh++J6j75WJ84SGltBBGp2zUFd2
	MjnWWiFJMahoOFFpNoXAGqtuH3eSZKfVS9/ZtT8QqVd7hmKMPN6C1+EI1g+PJiNWME7Y6zv63eOg5
	VAysVagMpoPAzWTAeq/sYDh01JyjMC/qHPBjs6Q6wDY1/i917xC5CTUDqV7naS8T15xtTry6htmUL
	Ak96gIFsZrgjZOTx/KMBrkEsLPOQ4kPeVH5bGhIsEPt80TNUQ6Y81oVEC1wwJOT2QJc8FKpRSooGv
	yAizZaxQgz8xJRXbwHcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEmw-00000002gCS-1uAb;
	Mon, 28 Dec 2026 17:45:38 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEmt-00000002gBq-2oX5
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 17:45:37 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso770602766b.3
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479934; x=1799084734; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
        b=fzTyIZTjaPSWCpy/HXLPwakK5pVi5Dwm772qfntDkgAQBUPmbcszXCltuuE39Fg+Fb
         tLh646wIbpz8B0XUNTYwIjO+K+w3+Ri51dxGX6sZBvUCNmEZM1vudK9mQpUg7tPXl3UJ
         MnScpjvfKtQKIanmO+ApSELtpZg74a5WgFzWyeUNqule3Q+OpIln0SvY+rIkqnRhZRde
         SlmtmYiPTimppLX7uF1OQSjUpJgb4ob6EwptzXaQXz0gE/we4g0IY7i2pMn88Ad35NM9
         3juihf627K7OBwXIuaTKpSLv16Qoc7yG7dcYThUQvOEIvfnDepk9pPm4xXTt1ABLYAKf
         /oyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479934; x=1799084734;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
        b=MEQAm2dFwxbjHxAfBSlTsKm3mGXXz4nZDK4ft99L+jDDjFH0zDa+6332VbOfCKRjDb
         Vqs0SvURwpGpBj90XkcQrV8COurc4A7bH7wk4YNvGIKZ2xCViWmlf+oscckMrQm3tyWp
         f6bkCM+atjgQZ/Bh8/f5ADvYhaQAS31eOCJFTyiBam9FxiMaO07gpws7okmix0vA+1Rv
         ZrGBBE8l3WwxNMlql7FsHNNc96ZxP94FPnPM5iK3HrqkGmYlU0Wyg3Nb3XiKsICA/2Gp
         N28sRgT67Dx86abamFV+RAZn934u6H34XrxGYJV7z2UXBuVmetl/mwIYx+RdFHoTGKLR
         tYCw==
X-Forwarded-Encrypted: i=1; AL+hErGS757Fj6fotMyGmtU/F80Ju1JkaG2aECC6ZlaAQtNrw0bQYezFrgIkvdG+csuiTUb4F2KQ9+g=@lists.infradead.org
X-Gm-Message-State: AB4q+uHd76qnAjagtvJm4i7s+gvIRJxaXgla9x2V9x/kcV4nIoPE0DJX
	ia2vnJiNcJiK074UcCCZ1OBHK2IHxIwgDYF5X2ld/IBUjFlG1CGIKMP47cjaqxradw==
X-Gm-Gg: AZFdTZeGvuD87AG5eGVrISmUx0NZZkOB/aCT0FQQma2TNOyhfEcMIqR1lU9qgVl9GQa
	CWfpbZ4hv+VH5jkhi1HI1hbK56wo+UttNLtSTgzKacBSmz6dRUvMWIPydtFDh+sK/jetnbsXlFb
	IF55Xaepcu+CafpY3jS0IKnltsg5jdaCcgfc0yBuAip5H3faXsj5A2Cn6qCni5yzwu6fYBbIcen
	cI3YV/nhiskFKE29KCI8012cJu/YFxYp12AG5k6GENks9dmnAOHGJ2jrLlkZEMlzuvV5QOH8eeS
	//6DeABudDruhfo31nPJN5q/Bg22fTh2mYCP1wDsetBLX8K0NcQNaJZUQXIu/E3o+fCQL1qERbs
	8zg0+Mirl7AnLji63FBDgfE6pIBTyEmfePn4Lmqjb/RVp8sERn8GWJxHbjz2y0i7G0uS6ex39At
	rCF5XI3FMqG25yxV7YzbZK1Y/4lRi3vRts1UJLXjtQBY473XXt2YxjJ6IAzJcAVJpTWfnV4pyG6
	cqC72WboCNeBxgqaRgBRLak+cNwJl1cmoLM5CtoAFEJT7JynSxMhWMzzTaoJT9K7D4b19CWaG7s
	/NGgzgF+tK+hzZlvlvDE+yaX9KUJhNUHeGiuccfR6YSFxy92wyYb/VusdlnhKdM6TIUMP4RENK8
	ZNX22vdKBtPpB78W+ZnSdYdJHMg+32yYq1g2E6N2k1GHMbAnaVCjNSCx5daZcf2Ku6ztvzCbtbH
	NrjuKTqdTeLXYQewvyGM1EUp7sMOagOH9jh1Y1G8dXHuyqPlz8syP2sCwtENN7nJKcKSRLxXGNC
	0iusNPM+hMvAX+L40Sm/jHW/wnQWxDnQjWLwvfCdwWGzB/170vuuftkgmwJOqsK5iSoP34JHMT6
	uA4n5chIzykPGSpkh2u7Jxdbmj4/gqhuKs6Oopv3aOAQoO03UuvLkFp6JolrAw==
X-Received: by 2002:a17:907:94cf:b0:c56:c0e0:900b with SMTP id a640c23a62f3a-c59ea811600mr1211403166b.26.1798479933845;
        Mon, 28 Dec 2026 09:45:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm792708266b.57.2026.12.28.09.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:45:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	johannes@sipsolutions.net,
	chaitanya.mgit@gmail.com,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] wifi: ath11k: reconnect the stations of an AP after a restart
Date: Mon, 28 Dec 2026 18:45:31 +0100
Message-ID: <20261228174531.3511461-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
References: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com> <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_094535_739095_BBE6C56F 
X-CRM114-Status: UNSURE (   6.17  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Christopher Griffin wrote:
> hostapd then disassociates the station, if disassoc_low_ack is set, and
> it comes back with a new key and new numbers.

It does so on my AP too, an AX3600 (IPQ8074 hw2.0,
WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1) with ath11k from backports 7.2
on 7.3.11 and my recovery series [1]. A WPA2 station pinged the AP five
times a second while I crashed the firmware, 3 runs per build:

  without the patch: 0 of 596 pings answered after the crash in each run
  with the patch: 572 of 597, 590 of 596 and 573 of 597, with data back
  after 3.4, 1.2 and 3.4 seconds

Tested-by: Julius Bairaktaris <julius@bairaktaris.de>

[1] https://lore.kernel.org/r/20261222215457.2646267-1-julius@bairaktaris.de

Julius

