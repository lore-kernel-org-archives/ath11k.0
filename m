Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9CF606A33B
	for <ath11k@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aQxYE5/l;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=iCWHvrs+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=; b=aQxYE5/lLL1BW9
	Ci7+XtsxmkBQVNZ0Uq9eNK/KkyNmEoyGmZHaHZAuiDTUyREPl2VORX6+/1TIv9F2WNAWqfQyZtPBs
	hKyqkUxhG7NtPblysHU1Lpwj7+si3ZpSHtTBra3jVHaX537TTBL2iNd42jyAXtD9OfbA3zn9d6npV
	MNMmwuOcILUWPCOJampqEL00aWWy+taLZrUtZI0IM9nnhPlS1jk6KH/DElXQmu3VeWaGRSlDMsvFd
	ngMVsCxi0xN9B4mfMAVgGtmZXLMrieuJifF5HQWMpNkMJ+rw554Yf76Kr9SO1VpG3Y+I0bzJTTBrQ
	gcURhq9tXN/kqsLY1pLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaYy-000000032hQ-0TE8;
	Fri, 18 Dec 2026 16:12:08 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaYv-000000032gP-2R3s
	for ath11k@lists.infradead.org;
	Fri, 18 Dec 2026 16:12:07 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c5235be7be9so303949366b.2
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 08:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797610324; x=1798215124; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=;
        b=iCWHvrs+QI0AbrfDzIXdPNAqmg5fQyZZ1FVpt1WN6MhJJPG2u9k/0DwbfmDlkK0WIU
         9Nove4xMbxGbokqk0AvV30WUWd0G1SMANzeJc0htXVqAVKbZCZ6ZRyLOpM4AgCxz1rX2
         A16AMl9ZE6D6hQlsH8YdmVzT3IZcX2gPH16Rgq+xScCqYX0yNCTWQ16RK57m1qZXXywv
         RFMkwJssFv0JUSO1wCJhNPL76hNIwu9yKcF+7fsrOMprtJOUH+I3uiC17lytxvR2VUdI
         BpgVuyUPI34lh9HDvcEEmTOPhpIIrVw+PzjYeYuhwr95tW4XgxkIB1jxSE7iZoTbjSIw
         sXdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610324; x=1798215124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7S7STPVTsWVqQts3Wi1OQGLbfTgeahd9M8AiIXXkpV4=;
        b=ZFno7T5M3mLLmnhAJLdIO7KlKIq/9lNLJUQL1xc23zh1MRWtnx5LpIX1V+bt8kP9Eo
         GKzzyUXudV2bQwzDqxmzTYpnb/LYD5PjsLWDukFkD6ybRWPSJ6dWikWzjJDtNM6u5l9a
         zXTYf/VHTwRrmBXPDScNHVBhyitox9f2IlDcVj41Es8oiZT4AUW1iZVeGgFecM8YQdYj
         Oj1TeSvleqiRxTKifY5m3N+cgrnl1TsUgO5fgpgTdLoun7SPxmGMxALwJvfF1/HqRKuf
         +KVLtzzjONrF0An9eL8oICdPRPML8PugxsSt8fpDAOhBPHB8LbdQrCecoZvdfCGD3JtA
         468Q==
X-Gm-Message-State: AB4q+uEYagFDz1WL7TIsi6O3Vk5P5pAh3f96kiPD1O2OTgOAWZM1Xy3d
	5ImylB+WUqTShUFOf71vPQByJpa8RxFvlQ7MnAp2nMhV1KgmLU3zxV5U0OkpL12myQ==
X-Gm-Gg: AZFdTZcZJnUyLLTXi6B9AO0QqiaA8nMO9WcnQ+rA5/dLzsYVdE33wLNoN+fOkRQr6yh
	5fF2qlg/lRrw0riwzkCGgnxRTvbZkLj8Pz6NKUYA+IT1mDx7FHRKuD0NvZde7pBG1X2SGSVtN5u
	kUd891WWQL8sdONdRNeKPMyv0XfbipFuP+IN0gSf2sKVU2U1D71aO6Qvgg9C8pVUZ6/g37PV5cf
	Eqx+SOD65aD43oWzB6jY5ovrZbpOFHcHXl1/CzvSCFczBLBJCIQ4pRxpqc92q0qLFpZOLiw2rQc
	TF/FmcW6hoHduD9Y5W0rb55i/j7fzaVuMAWR/vd8K+YL9yNlFbdgIruw5GQXrxhyP7GqJWP5YiD
	1MqQ2elE+SLDnZhAs/U5IVjGRJcvMObcFVZMjBWz9cE/szZtiEdnEmylx8SwNkclQDdtw+/XTyd
	NSuae3rqmyRm47WHWRkP9NkqH6hS5xJk1Cr0WwATvErXQnRuQ+layFhu4uY1C9N98P4LO3iuR6x
	AqDzUvDRAZXPag1MxCacRJKvhqz2k2E718X6U1rHThYXFuZ1tANz0nJsz6Wm4nnmaBevY1gX/HP
	ZtLBm39J4k9y4zOuDSplmVv6s0dYsGqG+kvNQ8h+fY8bLQ4KSSkgvBE456Fqv5wf+MPsXRNP8Ly
	kqoQVu+tRrNTP9yDQIS6U9v/RmAECJqPsoasFgY+Ji+XJhvw4Hd77mcDYJL9gSGlYS+JkYXfB9f
	oB9OCOvl/Ijhb5YW28SdypJvOlnpLt7jx2JfFtAkCT7q6Q2todZU2/6T0ETUo50aiNXQnZaP+vw
	J+30/f8CbEjwFmXqBh2sUtFjVBrHyap0nRniT5GpMek/gVzBKU4iGsP9NTzVTm9hg3l3NAtkula
	J1OsddUI3c1NdjG2vPoMdazXsEouEgWXa8s=
X-Received: by 2002:a17:906:c14a:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c56bf841999mr215310666b.13.1797610323515;
        Fri, 18 Dec 2026 08:12:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm271695966b.67.2026.12.18.08.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:12:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath11k: ignore the PPDU ID format indication
Date: Fri, 18 Dec 2026 17:12:04 +0100
Message-ID: <20261218161204.1403261-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128172827.1168404-1-julius@bairaktaris.de>
References: <20261128172827.1168404-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_081206_254645_C67D3FB6 
X-CRM114-Status: UNSURE (   6.76  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026, Julius Bairaktaris wrote:
> Firmware WLAN.HK.2.12-01460 on IPQ8074 sends HTT T2H message 0x30 each
> time it starts, at boot and after a firmware recovery. ath11k has no
> case for it and logs a warning every time:
> 
>   ath11k c000000.wifi: htt event 48 not handled

Jeff, the patch still applies to ath-next 6c17058df513. Is anything
missing before it can be taken?

Julius

