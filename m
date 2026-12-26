Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A15606A31F
	for <ath11k@archiver.kernel.org>; Sat, 26 Dec 2026 20:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kjympgcd;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=R2WwXV2e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=; b=kjympgcd9LcIRa
	OUhX/K6pWlhNTNn0qmI8gX0CUYzPZAhEklb6ZxwpLynJv6yAmD6MjRUzZCE1tNmXpAKVRAbYBJYqr
	seUqU5I62srpfEfYvuJ5aU4vsMEC8wQ/CMYi/XHZ9sGtDs9mU/xdoBDAKGakWOPZFFz7kzHIKAQmd
	FaXyFk2L3tpkbnllAgn7xuUiAeEJ/UhDGqWfpT/iki9nx+Ia6tzbrf2FLkPyuIK7l2PRZVgo4Zs/g
	qCWLxXB5VIuLKplIK+xPq2Hp4BPkLigo8dKBY1QRSQM1bbNxn5rB3vsRgIVBpVPDtLfz4VdkH1DFI
	bjVc8ZPrFY6gTzqtsm2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYXZ-00000000C7d-0AWa;
	Sat, 26 Dec 2026 20:38:57 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYXW-00000000C71-2Tf5
	for ath11k@lists.infradead.org;
	Sat, 26 Dec 2026 20:38:55 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c59a3761303so652555566b.3
        for <ath11k@lists.infradead.org>; Sat, 26 Dec 2026 12:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317533; x=1798922333; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
        b=R2WwXV2eZL77RdoZ+FU7fkMdgwugngV8p5LNzWoRMnR5Y+9cdmOS5OHgJGHq0kbLBB
         UuC/t4gofqd4S6C+9z+XNLZQwXSxfqUzugYfMbzACtZKJsmlKYUnyIsTJCx7qsTviS7M
         Jfuet2Tb6qzSgiZUWllpY/7Nj9INJpZ3NRejQ3GMee5ndFy6pLZt5pdnFPvu4UNOfYSU
         0W3XmNGSRsy7/tPWpzfdJQweJKPNYh8+Kre0OLgjpw3VuUO5XRV+f5cvaavrnaykMZ8I
         nhdmqtcJpBYGEmCe2iH68sjHi7rdJ3AaB3CIwroLskAPdSIp6DqS4fSNSYkhP+irxb6I
         gC+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317533; x=1798922333;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLFRor9qy070TaAr5/tBfX+mrfumpBDiOo9/qGO9YBA=;
        b=WVliH+Lthwb7wv9MGWp7H3B4P+2b1SapijnJ0D6tVcp2D0NNh7eWxFrpk1O85mamVE
         4yscJLf3RMrHNUk9Ihxtzom42Dn6rHX+HQXZR3mMEzetq2pg+07xZOx5uDPAZ5MUXImj
         sEWfQfzddBBsWEVOCeMsFSfRNtuk4fb4GXUnvfw6pDUsibh7xaNo0CJLz/te6wTfZJSR
         LNfzwJfrrSwRo0iP1PFs0+jBLB8VSWiuCSxq5+766BYz6R7ayz75SXy4GJC3p1klFa9g
         MCXmf8fmFNXeGE1KsVrjTGu0+ZsbPkoVq23e+HcUWvPe2IyzWmU2vCXIDiIz/Xr4sGHt
         8BbA==
X-Forwarded-Encrypted: i=1; AL+hErGdJ8yuoyHf5Hk/MeIfxEjb6Z6JPApTCccFmzXjq3Ww0eo8zJqKrW4Xl73H8p+Q45PO7ArnHlQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFHo0hszjcDugv5pw6dXXz4LVM9hfkpCGLafTZnki7xAi2K4+mO
	UzbJ2PrTgod1796LkEBscQamCa4DkkBqW3qRvW/D44jTDx2rc82vFvXME1KdyfFYow==
X-Gm-Gg: AZFdTZcN508m3KUjI6Nem/tzgghQ3PLJizojNYTritCGAi2EF7vjOQqQY6fkmGO2b+b
	y5hI7Ayu665SWHQrTFPRsV1QXNOgvqeMzPvVYOdxHPVMAZHYjvo+MMjQr4HlPCtWG+ajSctYIKd
	dOR3Zxh2p/fZ/3AcgB90+RsN1GggZhu3rzYPg+13CZBOBHi01vGtHY9CZstXxfefs25aFlxM2nc
	0mYkacYYtpuaa4szuUJMSoXftXGdoZ9Havx1JMC9zhNYo/f77lSMTIM9YaMWRHjuVbW0l51So3n
	Qna0F9I68Eu1DlTiGdYbgWxA0GbnMKDASc8ySGv6EwFJd+kX2bRBQvL0TQXjknI5va2xHCyplu3
	gS/vTksVHs5oHqQ+a02gv713py2gY2+tfj+taAhi56yf+UeZOHI6o2WtkijhYo9/VFxeIViRCF9
	GsWWKXTN0C+Zv1ppH9xuKFYNcoUKVEEQw2xBax+9PYSumT+FcvsrK2OdfVp7FkyYcXWhu8EafxH
	7zsYh2UiOUSPLOmnYH8/tanZ2c5765/hYtsouzED1U98Bsdoa8dVzMCsHt9BXZvkXC2Eg9wzyfk
	sJJTZ/GxoJfkgwWcOONPbfNFtn3bFaCZ8bYZmIf1kcHuyTykjJkkxc7ZosIhrnbmD8G3NsTZSyD
	8qS57VQ+4FHIKHfvwjU2j/AnteD1MOsWSdGIMiA31sFLQA7LvYTv/vUDAoliU1gXSPEZdamkqwK
	aJqBoMmGlRWXso+f77TQbtAWrnFTEn42ZVJoHmtlqqu9Ae3Sq7T3GuyZE9fNqmlq3PvYYpHtNHc
	WPc4q0kCixLKbe8rrkrD4Pl0jXXwh9YXlXeU0KjdJ/3xduozCRwEVr4nHzBUW3c6LOkM9vT5uYS
	n4pql9ba76kdmwEly2SjQojYEGFI8/wy8zA7tgnuxSUehuyXDilsbPLTbFk1OUCtLJmWr4xlmOU
	=
X-Received: by 2002:a17:906:9fc7:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c59ea94ba16mr1004362466b.49.1798317532775;
        Sat, 26 Dec 2026 12:38:52 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm632708966b.17.2026.12.26.12.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:38:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 00/11] wifi: ath11k, ath12k: monitor mode fixes and filter flags
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:38:51 +0100
Message-ID: <20261224-08-1252275-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_123854_637775_A4E53FB8 
X-CRM114-Status: UNSURE (   4.76  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 13:21:15 +0100, Julius Bairaktaris wrote:
> 1/11 to 8/11 are fixes.

I withdraw this series. Too many of my patches are pending, and this one
can wait.

Julius

