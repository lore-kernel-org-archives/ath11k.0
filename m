Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58142606A685
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 14:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fsOkXBJP;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v65srN0G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=; b=fsOkXBJPNyUNFd
	qTPBqt/naZT9JWxWzFILWqELf2ItaFm8jQ7n9WchlGrko5YBzdnwIBJ9s4bv+szkvqFwN+7WtrEFa
	6lmno98y3SIVZI8gvTdlrlrNlCK3EN1Xa/5CDVlzc6ymycMY0UcCuCV6hliDH/3fOaLI7OmNWAFi+
	ppjg7XxWRIYHoYL/FKupEzUSRicVUoNyIHCwVIJRUFDbudxOPG2+ACiH+R5lK+fqzVIDIMebBSEgG
	3wGHhJtwHCqoLDyyxHs2Qr9Ar/WWOuR3574ltee6MUIt3KLH442VEweO4ox7chSkVktPgvepo+T+i
	QGBYFMuQyGyDMrfm5WKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBdd-00000002QjM-0vJu;
	Mon, 28 Dec 2026 14:23:49 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBda-00000002Qhc-1sN3
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 14:23:47 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5690bc00e9so916807666b.3
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 06:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467824; x=1799072624; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=;
        b=v65srN0GQpbZ/UfgwdO96LOWXnanUrf+Ybh77Z4VpDQpmuQTRPr2RqC9NTPr/hyXh3
         Uty9frUk0XY8mc9ttzwJlpltL8A5duhKSHzFrG8GR549LCwDXHQp4GcCKablhfiBXr4z
         X8Z4qRz/hmRwdL4Z1VNypVuR0QuW9w47kWcUzMRiDZxYs44IJVKWN071hgbfCfV23P8x
         8K3e+oFXngQD74RuOLwAL8wBhNF2dt8bbZoexo/Y9I5rV10Zcb9W/jDhW4W1fmziU0oZ
         vfwKPEjm5TPjdU36kuy1UpBev3OfZeMIMIn9/Jzto7z72r9AU/RVhYq/2QplV7w3fss/
         i+ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467824; x=1799072624;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T7VQzYA0KyFijIcZnOFK0XuLp4ioqLH2vy/z/4rM8wg=;
        b=A8JrBWh8LNzB9tLqryQMHQwLMi7clCdf+66JaQz6QJx2yLeZMFeP4wWQWjTzoN4y2i
         N4+5QKidAKQ7Oj8MXuNGZ9HaDbHpk5IB3EznwPURChRSzC5jCYJRdLmq8JDv80NGJrOK
         odG8tTkSmMMoSohfCQpyk/MpZpQVNpRzqhgaNK0v8tnvrsjR/2toqZCob4jvtBS8dUiW
         dtLZHSc+ZJx0R4Q3eASNJ+ypPaZfL1RXSqTvkQc/AmKGBFW9dqyNVOcOhaZoH/pt6Shz
         L33kpIbt7Sw04ni2jpkTvrATaRkbjgq8DHmomHQ++99jf92ehJsJ8tsAab1BbTP8QNRq
         6YZQ==
X-Forwarded-Encrypted: i=1; AL+hErE2kGYUGt/CCgA/T8CNdjgwgqDw0AdpbO7R2H8HIH8cZQqmqeBufKQR9rmCu62c4dk08DGf+OE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGnG+I3GaLdtcvdthU9eAiebRQYX91tlXvCK/KGWRFBxl1tbkrE
	XsdXkWbRq49UeyJBtWNEouN6WsGKmjRLrbJd5xtwP/Uhkv65ha7TazetrhdVOb9OlA==
X-Gm-Gg: AZFdTZee3D8TC9OKo8nbsh98H0SF+3AuZJdH3ddFND8fokU6Wn9szuCY17GUuvk5TlZ
	fCCjmN95C+puz+dSC2GNKezxskZZys/YqK8UU8R0pniff89QLJ/2kNywKamzXYvEQitLLUu6fJ6
	8+1OjmVxy7BzkhUUzRH1Vhq6pZdHMJHHZ6tLi0DSJVV5gr5RhxrUcs+XTNTWRl/MA29wb1BuCKO
	djbBP3zkpt+62RtKiPUz76u9dVUWSnYM8PNelmRCBbS6EJr8cFPC56JGpknabJnrIxVBIXwJvdq
	6J68qFua7m5tNZjmjP9ZC0lQKv1w207xXMICn+OjdkRxYiWpHuglsGIo41ex4mA0szJA57e+dps
	BRhUrtYVwp3MvyKabEM/f4VTxFTgHGN9ExSx6vtCFoxRM66b7DtnrfZ+Jl5eRy8B43CBJ09gJbx
	L8A+k4AmqcG6t09k/nfQChZCJ8A+iYJdmBDlD1wuWKy6YdRCdTArchnCezdqXzDBKmzQStlx9Mw
	UyV+d9H3FG2g6KxYff6Rfp6jBAlqBZTeCfoTLoOLBS2IyCU8Y8grlzOVOHkoU+jQ8MFvLMkJxq+
	qKTDHliDe3Dk4lw8zArCQiZCyuf1+xIU9nkhHwwZFiLDbmwrRGACRR8VvOkoe+L8pZYXo1wCmDr
	zHvy70bThMvVp5YzTrPXv6gZ35810QzcqfwwoDqgM3Q7wATd7M3715Jj8qLG4rmx5koq4ds8Jqe
	mC/EBu9isuLBeYKlZdTXgg5hGr3f+58tvXLWhm38M+ct4PWnqSQQDbiAhhcXTYR69BYKwhX/erA
	8koOzW5Yq3kV4jZNdKhajuxJSJnWw5jvECwuT7gf7ZNQRgQs/Q9MzLFvB20sDzCY5lxtOTeUlQH
	CVQMJe7r8/zeic8pwyU6pwCKNO8KuuuAO9VmrQs9RjQdO8VEyd57uPrhjjd6vRY=
X-Received: by 2002:a17:907:96aa:b0:c3f:153a:865f with SMTP id a640c23a62f3a-c59ea826446mr1216854866b.40.1798467824516;
        Mon, 28 Dec 2026 06:23:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm764465866b.80.2026.12.28.06.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:23:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	tamizh.raja@oss.qualcomm.com,
	nico.escande@gmail.com,
	john@phrozen.org,
	kvalo@kernel.org
Subject: Re: [PATCH ath-next v2] wifi: ath11k: report TX retries in station statistics
Date: Mon, 28 Dec 2026 15:23:42 +0100
Message-ID: <20261228142342.1262144-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
References: <20261222201106.1923711-1-julius@bairaktaris.de> <CAKobHXD0bAM_Wt9-YH05_P=QAzsD2KNWP9zrimkm2M7HWZ6ZLA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_062346_510204_69F42EE2 
X-CRM114-Status: UNSURE (   9.65  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Christopher Griffin wrote:
> On the IPQ8074 (40 MHz) v2 counts too many under a full TCP load:

It does on my IPQ8074 with the same firmware too, by less: up to 336 in
24 runs of 12 s with 545 to 173194 retries, to a VHT80 1x1 station. The
largest gap came in a run to a station that had gone away: v2 counted
5523 retries and mpdu_requeued did not move.

> I don't know why the IPQ8074 firmware reports them differently

Here the difference is about the number of PPDUs that wait for a CTS
(response type 5 in the flags of the completion TLV) or an uplink MU
response (type 4) instead of a block ack: 5520 MPDUs and 5528 such PPDUs
in the run above, 340 and 340 in the load run with the largest
difference. In both, every PPDU where the TLVs differ has mpdu_success 0
and an ack_ba count of 1.

> Taking the larger of the two fixes it here:

It is right here as well. With it iw stays within 13 of mpdu_requeued in
the 24 runs, and shows 3 retries for the station that was gone.

> No PPDU had more MPDUs acked than tried, so the "if" doesn't change
> these numbers.

Two of my runs had one such PPDU each, and without the "if" the counter
goes back there.

Julius

