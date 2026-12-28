Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FEE606A682
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 22:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WnE7zgCZ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrrCgE76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=; b=WnE7zgCZtSKlGLqDNwjNr5USev
	99KmlXRRsVcgmuaLJ36G0STwzFUWmi5Tays6/6jh19ENmm4j2pzq9lGnol5YFKWzXbE4tGbTc8i23
	dDCcZ6BUO7OU7YC2MLV3CZgZ9av8VJLSn9XGKJ1YKrbJq4bWGw6m5udlSXXRjC7EedwUhG5jyrblA
	0yQoQlEfgvIN3aiLFkYjUToYqtxjqf6mTsc1qij6JD1nub9wZh5TNLQhNnLI+JfWbjKVfebLHoykU
	9GB5zaUBoaeTXxXSimjEZ9UmZtEAU/36KJeUUkVZpPWlS/8MuTmauvSzPIddfeLC1s7uUbi1ZDy7D
	9muSsrUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ14-00000002zrl-0FW8;
	Mon, 28 Dec 2026 22:16:30 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ11-00000002zr3-0Z4B
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 22:16:28 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so46145217b3.0
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 14:16:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798496186; cv=none;
        d=google.com; s=arc-20260327;
        b=DQY5q3iOWrme5ZRykx8bMFsyCsSX1DhgUT/QqpKyxDgsygLmqN1UCAmRnx45LADGVj
         S5cP/+wIIKi8jj4X1zr5szEE4zM/UGre1378MVN58cJgQzaX31IeEwsHpLGinM2JOaLM
         fXyBCt5nU9J2daRas0TKa1oK7XWUGWeddDHaZ6UGluWckcBFVkwpAMJ6MzJFWYagbBjy
         nMIArH8QZvLN1kA9oN6Y6EJB9OkWRz0NKXtq1hMONCCqSQPYARx1/nC6r+qPOE6/RPUZ
         z28lskGZqfaHuvMqIcvE3Fbk1a331b9td3JwPtSgiU0f60bfcZ3y1eeCcVGjeANv7pIp
         FPUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        fh=R+egkPq6cVTt/7i0OpL4A/1Jfz/fVpMenrNptmSbtfc=;
        b=bz/1mAQzidwaC7V3s6sm0SwVdQFCKnshnTACFN00EQQL/+LlxSCcwYjTs0gyGXim9F
         d9oSQxN+gdunuBYqUklUz143uGvXuq18fXpitiSdv3bPl0CfLP5PGqYsJTFZUE5nUwWC
         UuvSRmuF2QyO+iZQ+Cix/7mDNoyw9oPgtmQUQssOaSCcTaU6LVRmLv7HLP+G2Wcto+w2
         Jrp0bDGKdbEmWoZzkjgZ3NwHDeCbFiCa2oNewRj7YdDybPoam1yCYZ3RaQbrYUbYcR3i
         grwmVfzTGaw9IS3w+rScMjZ8W80P4osQLEZRhODHAkSrXMBbQKKLjwLMiHf4X0TTX5Nx
         xWFA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798496186; x=1799100986; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        b=mrrCgE76YEnGxHQKFZs9ut3DE9cV9lhDcwqrnfOq5OCqmPoWE2fF+3EN/Xy13F3FGJ
         DmLIwFkPveQcRCR/dT71DYZuyGIs8PiMNOQHWP4vGdOjDoRHeQPM8PO4QZhFoVp4JEUo
         ol5t7WRXptqMZZommErlz4RTXdOaBupUy13910h1MNDGD9ed6en0K6AS0ihR9u5MGkpi
         IficUSg4CJnO2c08/5WbREfdKpEM97flE5RHS8Olvnb3P5kQF2p/QNOHJaznfqrF91s6
         5mhuI1Z1aC+RSqh/+H74CqKwM0WUVLXaBkQfvftzdoKhMWXai4i9fdrph3nxDw/7Ol+c
         nFWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496186; x=1799100986;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        b=22DJvASX748/pPU0CmJPc8gfLi+o8K4WGMRRIMWOI0P6+yR49Wm0r89ItTUGc6PrBV
         PenbEu1CwNTRi8C5yZuuAV+UnxhxHdeSbCharxLWvbHHHcSyk9YM7s1CawTHpNjWvkRR
         UInavlnXJ3Oy9qotcyD5My1AmMYTkl4GPxjJNm/oAaBm7yP48sXhWmUJ+k4NgWQLatwH
         crhjeM/v67lk46ausJMJECexJ/ULflmoLvcE4HaTyPj9fOj+Lk0KhXqMC8USvZc3zda5
         HDt53AaOdt6Nn7agkyfjiBn9+xBuC1J5cqqCN6VZj6ewebP/l3zpQnaebfhsrV3c/hPV
         y9Rg==
X-Forwarded-Encrypted: i=1; AL+hErGnY5vJyc6BX7VtrhKXFyUnoOJd+vIXGA+0ThnRPKNbv+phFflmF9Hz7JWtCWxDe2n0QQXrwNs=@lists.infradead.org
X-Gm-Message-State: AB4q+uFEamMe1t/NCxAD0+WKCc9q3HwwsPbbao9U0JdOg8oFn433X6cv
	ruFR10aqZ6dP7ofzH8Zlrp8AM7BL5jNpdyAAv0zJfE/Dg0gBTQRl2qOnnlDRLHQk2IMiWMfjrYR
	PgzLDGB9kiYfnjMBtCkPtuV6t7K8QiL4430XvbTm/
X-Gm-Gg: AZFdTZccwA9ciiNrY+53Bb54H2002UwSIhUjXB5zzRMSQWjWP8vlHzEXeAsB7SXPWKl
	YhrJkNx1DRU8v0w7vqCYFIQyrS48du8BIAkCunU5b8potL84XxnKwi4Lb3shhQ/NTyWNMDUCr93
	EX8WgqBD9UybKZ1WzS8vZV1m1TAWiOWvJNs4rUeZAJmF+PpMkXxclEqe0CYv75eI3ZXb3dTzr/u
	iVOjECnpEuge7VTIQSC5vAHq4pOGH8+qYOxuHdEalmeCyRESvOuSCF9TNqwpocyXnNuqiXXT39L
	d/zR+8MwBI+1WW03kbE0hmQq2YTTUDhuWxEaKfiU6f8FQ9Gv0utE9JLsrMijWzsyJ01+wF2IaEP
	ADUfMvKDN9hFOQx0P1j5WUjk15weu5VtFZSghwJxdAH8sKLRsYAAOePKUkILy0Js5L2NmoOPJfh
	MW5GFpxJ8ogfmLy4agEPEDFdaNiLZvNhteILMuHNOPvq/83gdMSDHBSw6RCX361UaI1sQ34Dtns
	zGSCFspvLkWXZCsBHqfhk+CtOk25vfFlc8govt/FnPzzNYpunHbJ3GgJSPHrnZ5vWb+KWt3997p
	GaiRzg3P6m6MwrYWTEaRsMNDzTkX+zNA89kudANX9At9W7qsYDQ1B04JHSotESgBXudBkJYfGgJ
	Fr0UNGNSwzvhBF9RtmZ1Am7xqhGjwzbkbgR1R5OMEdayei6iSdd30
X-Received: by 2002:a05:690c:a846:10b0:8b7:f43a:ccc2 with SMTP id
 00721157ae682-8b9192ba92fmr32930707b3.43.1798496185796; Mon, 28 Dec 2026
 14:16:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222221535.3685834-1-julius@bairaktaris.de>
 <20261222221535.3685834-4-julius@bairaktaris.de> <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
In-Reply-To: <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:15:48 +0100
X-Gm-Features: Aa3M54qX3FULedW3H2tLTzwLEoQIG8nq-mwgurYjP_ZQlSDSy4-Wk7rlfcxGXfE
Message-ID: <CAC1t37KUYG9e1Vw+XYVASyWcXLXCo0-Rv41aKzPMWVGMGq_zmQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only
 for a legacy rate in the AQL estimate
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, jjohnson@kernel.org, 
	baochen.qiang@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
	nbd@nbd.name, toke@toke.dk, toke@redhat.com, ath11k@lists.infradead.org, 
	ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_141627_220356_729835B9 
X-CRM114-Status: UNSURE (   9.73  )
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

On Mon, 2026-12-28 at 22:26 +0100, Johannes Berg wrote:
> That now fills stat->band with a random band that happens to match the
> rate?!

The airtime of a legacy rate is the same in every band, so it doesn't
matter which one is picked. stat is only used for this estimate.

> This isn't even the first patch I see that tries to look up things this
> way, I think that whole story needs some thinking, not just throwing an
> LLM at generating code.

I can also pass ri->legacy straight to
ieee80211_calc_legacy_rate_duration(), then no band is needed. CCK is
just 1, 2, 5.5 and 11 Mbit/s.

Which link the rate came from is a separate problem, no driver with AQL
reports it.


Julius

