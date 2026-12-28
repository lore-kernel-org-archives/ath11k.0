Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5629B606A31F
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 22:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zH4y+jUw;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dLQLMq2M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LiJN4Z33ftRYjDux0khnQHRp0T+u0/49d1dvi/KgZvQ=; b=zH4y+jUwA6rI+0iRlo9t4ndo7q
	w8IeZBaEH58u1AZoC36kX8DR0t5ZYfOJRHcD2zR+IJwxsydOPeY/C+cwVOK3MKJ5MJqhzJ9upVxAT
	aN8sBVmloU/kCzqJp5adioYoluowSajBmEO33xsE8BF9HdCUI3L1mu0mW4eeC2GezN9bayr8VnCyx
	+p+Z7GrTfgyT5w9hBEH0swSb/JBR0Zz791olW3LPlcBwH+sOZLy5YXmvGygYYP29cjWWY6KM82nGZ
	TJx/x91mHahsFF60l/zER6ekYRr9iXL1FJ0JG3XJPvO1/fnWe/uYCeAYaEuj5lotJX++Pe7+iRzDV
	c2/87h0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIrx-00000002yEf-3vcN;
	Mon, 28 Dec 2026 22:07:05 +0000
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIru-00000002yBH-3pY8
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 22:07:05 +0000
Received: by mail-yw1-x1133.google.com with SMTP id 00721157ae682-8b92245c36dso43718047b3.3
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 14:07:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495621; cv=none;
        d=google.com; s=arc-20260327;
        b=fbL3zrLZ6UgwTT+kaaH9NFF6T2JPKOd6BovO0ElfH4aun1uWAKjNY1bqbun1mIpw62
         fgXfdYgMClRMBcihSzheUWFJssbuQTVY7bYIxOaWqyKKBkk41X4Hd0NMsHoX9caLsf+h
         Ce9lduFoDp2Pbqu05Tu8CzzDLyb5ooD4aRT4JDNDicb8j8y28b0Zid5GBJIxwMtJPQP3
         nQ9qwAW3aH4p2jZeCGHND/X1mrFCPYqNpk3ar8iLsKM/FVmcwio+h5hHuATKuvacwGgg
         QakXv9YygIX48TQxE+AGLQhmFVctw3lrCgdZdS6tEFxtnAqbl8ETuSooC0FZzWmvVkk1
         FYiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LiJN4Z33ftRYjDux0khnQHRp0T+u0/49d1dvi/KgZvQ=;
        fh=SmyUXcErPoDzYhtrpI7DVIdO7m4wab4JjUXIlvr3UFU=;
        b=sUuH5zTVooFVEqhpr98VyBuAs4xc4L1+s/ygAbQ1g4WlLpUxYXNuA7LN2M/Lz/Ikrf
         KY9DwnvNxB1g8mQ72pdPVLJhChwE3rM8eYaXHaVquMjEiQ8QRY/IT7KwdZTjH24e+r2/
         rGEnRwhRWvGHql9KoRITaCs4yr3ueImMC18+YYsht2rx6S13QL0HNZznWhX9QSOMeO2m
         GisgjAG92Hk8WYY1h61G0bjjAFmL2//xKHcazr4B1KEqf1tQztI0OrBRitmTPnP6VJru
         fCfuwoBe0GDww68pqrvDFRvGjFDXWAcxOzT6gCv9qJFP4foIA9FA7u9bE5jwKVyokn/P
         EbeA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798495621; x=1799100421; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LiJN4Z33ftRYjDux0khnQHRp0T+u0/49d1dvi/KgZvQ=;
        b=dLQLMq2M5Gbj61PnD4WCxfgPMB9bbFLtvc1M5mDbrSCjQweKGmSlj/kPYsqHg87ux1
         gJod6fwQ3hYg2gM7OOBy5IQAbX8d7GU4yB8nKhNlvwQSXsUUvLnRNSd5obzn9Q71DeS4
         jAlVpaKHxCYQ1Oqo3cdQQEAN7oPhalEUSxJtSIESkYzo/gA++vp8/ZJINhl2g73DxShe
         3feJo2dSyjYX2aKqXMUGH1QkLN94l8n3vh5zt4NVa4+AxHJLOeotOLR7ewstI93spRUh
         +M9eigYK4S6ARgYqOIX71oLvvhgBJ87JShbCavi+scsYEhsGxRE2bwGRfp4YmNa2xwYL
         irpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495621; x=1799100421;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LiJN4Z33ftRYjDux0khnQHRp0T+u0/49d1dvi/KgZvQ=;
        b=uiCpxuu4qd6Gqw+SEekwu7sPqeIj/4WGRaYPsh+Zd3aTL7M++kE2Y+pSkIhMEGQz1j
         AEY7KmNLuNM2oJArMrIAKHphc1pJNUmVVHarmygc+lTe6jR0vxe5CVxfvFQbVWXf8Vo8
         SYy+VUvAwBatkvkJLQzGPIytqSSDeWOFbEBXVQmEyBZzSE96ME1ahOuivkIeYUXoGhyp
         ZkQ7sOVdLytYmmes+gEawK3vZ501iBn967X8XPB0PeJXfEZnr58sVK4ynZ4enpvCyeJV
         aGlmZwBsUF+PNovtSXtzFN/9dXDNSgsw7yo7O4Nv72Lpx0E9xE3NjYAqRxY33zLehIXt
         L9pQ==
X-Forwarded-Encrypted: i=1; AL+hErHc+p8mQjxlpab9jAg2FNty2W/b2ZoohCE4bVH0Fcg4mhkncFy/ePvgk+6uP7CNy58sJChKei4=@lists.infradead.org
X-Gm-Message-State: AB4q+uHdXgDFRsGu55b/64VfPiROp27rC1dM8BSjePk+1P74KTwMiD6b
	kcQV65MapyYfPJVZvZqaEwFCOLQKrf3owrXmqdNmpV16viYR+Lr7t4WbKZeLlpDRZbYf8G5isab
	2EyPnqQM32gmHZ3V2lHOU09/PGY/zRHeFw/xRElwFsrZ12Jwdv95GvgoVk8A=
X-Gm-Gg: AZFdTZfJ4sYj8xYbkT3kNAWVWy5arHdrAssUitzFpFFtAPztDq8CZd9o5TFgER4IcZZ
	ngrN66NWq8YCU+1vTgsNZ5az/M+ZT/6wdmFT19f69HZM5fV6h07ybim/kYEe7WbYGd1WszcQ6qO
	eKJHUpV9D4+LVJkE4Cnq8WFkkjRj5ByUViYkN72Um2y/H8uABmBYnE/FAd3g4PSEYG0MrRBzmjn
	RpfyazQwSoRTCxh3qnAOFrpJT6P/+J3wT9i2tjiJysJdMp4tFDcrwYy4bbvv5ZxOJTYYRgsFfku
	hC3hc+wcupISUpfGoxjFF1abBXSu/BLGfQFpTlPDIFjIaBBSmZBhqR7anPhGnPhM8CCWg2aubeZ
	/9gFyRP+Xdsn//A2yFxtUdZ5MOvpXpUEpylo7cYe+IrfdMerPz3lTRjYUp5pNTLnxQM7Ls+IrfX
	q1YduONWWScEve6dGjdPfWJf2Wck0I7mRsS8ReBR8kxovRE8lBZYD5h7IUBJo/97mJkwpiexc/7
	6zYHNSJhr+lbg3OGTw3EOKaJEXK3iwHxDP/hYNiP4y4PaZIFbA+WPhsVGtGmO10xUohdeSEvnf+
	dxL9qVUebUeGf42hPYAJYf2uguKLZsZkbZPkeMZIKrU2FxU1vFpCAivnZ4Cuv+6zBglOL8cOUQr
	BvpzMyX89Zhlg5fHMy4cix9GJbOLQtxrQ1cEHEhzC+jMIaAgBYY9r
X-Received: by 2002:a05:690c:d8e:b0:8b9:502d:6fa2 with SMTP id
 00721157ae682-8b9502d70e5mr32596747b3.39.1798495621378; Mon, 28 Dec 2026
 14:07:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222192245.297995-1-julius@bairaktaris.de>
 <20261222192245.297995-2-julius@bairaktaris.de> <f446edf270ffca81de3e4aef0b67e41d327c09a2.camel@sipsolutions.net>
In-Reply-To: <f446edf270ffca81de3e4aef0b67e41d327c09a2.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:06:24 +0100
X-Gm-Features: Aa3M54oeSyePnuYyUt0jLQVgB65sDjWSdJCkTjf26zdpP0fFrb3-Xt4eEKaa-A0
Message-ID: <CAC1t37+ceh1hBhGnbtiLtS7R54Paa3fXm0gv9dpr1rSb+j7S5w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 1/3] wifi: mac80211: count the segments
 of a received GSO frame
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
	jjohnson@kernel.org, nbd@nbd.name
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_140702_999215_ABE2B203 
X-CRM114-Status: UNSURE (   6.03  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-28 at 22:19 +0100, Johannes Berg wrote:
> This whole idea seems questionable, why bother for statistics?

My ath11k patch merges TCP segments before mac80211 counts them. In an
upload test 14.6M segments became 1.36M frames, so "iw station dump" and
the netdev would show about a tenth of the packets.

> Also your LLM got confused about documentation style and you didn't
> bother to read it.

I was unaware that this is wrong.

Julius

