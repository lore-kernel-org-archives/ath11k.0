Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0F1606A31D
	for <ath11k@archiver.kernel.org>; Fri, 11 Dec 2026 02:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oNYR1Jmq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Llr/YWb9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHwbXI5O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G7ojf+MRKZS5FZiXIVNx4lzTg++nwmuUMdgrRC9E+y0=; b=oNYR1JmqGFimtn
	E2JRSo3setOx8cCMef6mTRHW7FPYBzFvyhf1DeQnNadZbShFArkb0VMFWRTghWdxTYjEGrpHVReUd
	qTL6mAt/mjdSWfmdXTAFtBI15EXZssAJmWRjeybdLqu2zRk0pPMtWcz1Pr9zQq4hATmgHc9AYaWQb
	2f97/rklyeThvAhDE0IgwVRnVZrdzrPUv977eXhMlGGWoBK1vHZC8Va4KX0bsOj9fXU/emIfy2q9S
	qwoE32KsaG7qnQJd55pGgzBhNFB/mlhB74VnXIm2LpRx+4WOTyfLJerX28oWi2wN25pJNAHXojWmE
	WfbrRjHxRU4WHgBNRFeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqbT-0000000H7Ze-2koP;
	Fri, 11 Dec 2026 02:43:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqbR-0000000H7ZC-0GzQ
	for ath11k@lists.infradead.org;
	Fri, 11 Dec 2026 02:43:22 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJjHZ2283115
	for <ath11k@lists.infradead.org>; Fri, 11 Dec 2026 02:43:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G7ojf+MRKZS5FZiXIVNx4lzTg++nwmuUMdgrRC9E+y0=; b=Llr/YWb9PpLMUxLT
	gW5BW1RoeVyI7iMhAi8POCu5R0AdORTg4jsh6NWqRMw8ZPlf5aW3LxlrOhn5382A
	IREwl13WAkO0QkrK5vx0smLq8DwF/083/8QFmpIGNKk/SEe/VuC0XOP7nO4nsplR
	h61F3+We65ojX+kzQ2vSSG3e1GggsdkZ3V7kWFjkomfRqbAb39Era/ZQ7qqqLnWL
	o4r9jFbsIYB5AkyWo1kNouWbRMf8F0Iwj641kkh4lRt467kdH3coNUys1whA4qgP
	0hIciUXanIscZGFWBYKD69wRyB36wWnCsisd1LTUGvElIvhq0qQQJuBjZeOf68kv
	G3uwqw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1sbnu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath11k@lists.infradead.org>; Fri, 11 Dec 2026 02:43:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso487116eec.1
        for <ath11k@lists.infradead.org>; Thu, 10 Dec 2026 18:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796957000; x=1797561800; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G7ojf+MRKZS5FZiXIVNx4lzTg++nwmuUMdgrRC9E+y0=;
        b=GHwbXI5ObpPklFAd9K/DkDfhxrLstCJkMYMP5xJbWUKpWioSYGXjvhy5CwcDxZxzx9
         5KyyRFbkMy/uCzfNq4JgHTX2ojYF6u/9Sd8HvK16pqHjIj0jWOnL8ACLTesSvN38AWVa
         ymDM0gOYiy2jfkCDOfbOgz0jq2pBmEf8CQiSr9+elu0pCBzNmpJcVfHggkNiDtwZHDV4
         p+lrU4dnCNMe8xrjI29sA1clwjuP11a543ZMn+ILJ1RyXpt0AWykFstDzwxPnT0xtskH
         9/HhMVp8Az+caP0AJ4y7yJOZGNsR40eUCGiI0lbIhiTald1bXcy8IEHgdnsu/I3nIQPb
         hdtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957000; x=1797561800;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7ojf+MRKZS5FZiXIVNx4lzTg++nwmuUMdgrRC9E+y0=;
        b=M6EmQlP+DSML92sg/d65Cky1mufxvMEs+/44khN+LBicViAVncke0Fapx+9ohwwrIV
         vREHUMbJ4Ch9V5JeuzLCKvhmC7fFUW/fY3AE9zL2ZcOaAL7sm45dx/RR+qemVcr/26Jn
         SGeLKFj/REbK38DicTJ2HlFKG8UQ3hxue73/eOtkhimlxr/FSBO/AxvaQKIFs8w1UW8o
         dLaKgCXbamyEGkRtj5z/FQXMD/+V7zHgwyOylvs//KNDfCgMY2yrnH6VV/8xXILB0/kQ
         C26bG5b1s30HDbUFwjO6lt1ek06ELmApgvWv84q/zC6c5bAz/1u5ZeHbSPGDQ0j4PxLw
         vXzw==
X-Forwarded-Encrypted: i=1; AL+hErHHzuhuuOgZtQDFvzsShInJ4PcHyM2voz4RL3QSCNMiE+hhOl8O95y/lovt7DEkq/g8yykYhRA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGI87sxHXppdcniGnbnBMEmKN0faHW9E8KLo/2Pd/DJ3I6AHU1b
	mHOaT2jHaxQjO9Lu+NaEyIRC+a9R/AQw6mD+VLGvsHeOM8Q0o0byTQpzOh9//DgKLg4j79qLBB/
	xTGVvXo1mBEvC1IuupKRPjjXaj1Orwt2JxJumqvWV2sY+LdaoFlxkp06Edq/DbaIHqqHvAHWC
X-Gm-Gg: AZFdTZcbazrRLOYtHONAU0AdVxfkpfJm68ZHWoL99CUzwGBRQcicTz8efWUHleJF+FK
	hdBa6ED5cc2er0cizxf9Sdu6+I3qdyl3Sd0TYkZch32M6/YM5BQxcUp2ZiOfe63EIbj8fT57Z+x
	HNQ8dgaXL+gAxpcMNfqGXjAduWUFFPRYckmNSSva53QQHQAuhdEbGJEk1oK1QPfzGvsnTh2k+Pv
	JjwxzWv6CyNPHBd/qAxYGdrq5sGtdQ2LIOjNZfuCsgGu/Mf6SrQU9rTLNQFI2RT+hPv1R++4ALZ
	DJdG2Pgjcv0HGcifHzUtiYfFlnGzinbUUYxMM5cj5FbR8SMGv1+r/arvC+TSp3U3Nl1AIDojJ41
	8GZpA1RSbBySG4kIFwod3teTU0TRiTwQJqcmSE8VWGXVX5S2d40iqi3sGV6nK/exnGu0JlwZrio
	/iIptYUynUnh9cRZNkXFFDUMdbbdVGWQg76z7Xd1E=
X-Received: by 2002:a05:7300:6d05:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389e36df016mr1040738eec.39.1796956999495;
        Thu, 10 Dec 2026 18:43:19 -0800 (PST)
X-Received: by 2002:a05:7300:6d05:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389e36df016mr1040720eec.39.1796956998873;
        Thu, 10 Dec 2026 18:43:18 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm744305c88.5.2026.12.10.18.43.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:43:18 -0800 (PST)
Message-ID: <48e4ca65-0338-470f-bab5-aaf38d8c2313@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:43:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath11k: read a station's TX rate under base_lock
To: Christopher Griffin <christophergriffin05@gmail.com>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
References: <20261114-ath11k-sta-txrate-lock-v1-1-8331a03b1000@gmail.com>
 <a346e622-8fe9-4912-9ded-b531b1bdc82e@oss.qualcomm.com>
 <f7ecb009-4c95-4ef2-b569-3b2069298c41@oss.qualcomm.com>
 <243aa8d2-ca32-4827-8675-70be02b653d9@oss.qualcomm.com>
 <CAKobHXA957LGe7d7+NdXrXWNYrF-7rs7WUx_YVS4Ft4q4kq9rg@mail.gmail.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <CAKobHXA957LGe7d7+NdXrXWNYrF-7rs7WUx_YVS4Ft4q4kq9rg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfX7TVSO9kPDz1s
 d91FEE0HgZ3H4jjoJX4xwom08RwXVgGjy+Fnd5jnw9Rl/9Upky8jVWiE0r/+AhY6+DHZ1Bp01kV
 yno9p7x3/DSfZPInBJ6zVtQ4m5uph9AvARPm2vnUAiZPlwZrgcGYKDepTcuUqghE4FbmqXieMG/
 jqARVw2+zHQhzOzKGEJFpo+oGC6ML9fhEEwAgEtBzC8HSZeoOO0/q/xaS4GqJH8bIg3EM2vYc6V
 6EqRnHb9ggyZUrerUwrpvQKTxaukHHGLbIzdBX4qPJ4qDqX+KCRIBlMAntfwXFbNLOGertEMAnu
 cnbRxZvKWDbEG/FcZqXI857+RG8YbhpVZpvB0KKFzbDQnEZoUbz3TS1sopzdIRh0T4SzBK1doSQ
 O/hKMT4HroGqIfqN/9xu3oZOsOzaQKcuJN4KEnHmHxKM3pXWinmN8DyuZzNP2Wsf2SHAPmECFTp
 UFEeeHqTgTFm8oZAxgg==
X-Proofpoint-GUID: YCCRwqrfnxE0hlDeGp3Doq7G8Vt1HJTS
X-Proofpoint-ORIG-GUID: YCCRwqrfnxE0hlDeGp3Doq7G8Vt1HJTS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxMCBTYWx0ZWRfXxB0zolSxCegA
 Jws2ChxMyTtr7a1iPrE7cFUmAo/ZVxh++0ZQtr2mG+OFM+pPjNtKYRs2uDYKD/hu/JRB57g2/6f
 qgXgUjl9zsak3xia9qODXwbsAEWBJmQ=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1b6348 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=JGspk-YLWA_CqQjU9p0A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110010
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_184321_108701_EA6A8FD4 
X-CRM114-Status: GOOD (  16.07  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/16/2026 10:57 PM, Christopher Griffin wrote:
> On 11/16/2026 7:51 AM, Jeff Johnson wrote:
>> Please check:
>>
>> https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=9d8c2294a34e5ec38b674a8a1a5223522cfe3842
> 
> Looks good to me, thanks. Reading rx_duration and tx_duration in the
> same critical section as the txrate copy is right, and the filled bits
> set after the unlock are fine.
> 
> Two notes on the commit as it stands:
> 
> - The Tested-on tags are from v1. The two added reads are reviewed
>   only, not run on the boards. I can run the pending version on the
>   IPQ8074, QCN9074 and IPQ6018 units if you want that before it goes
>   to ath-next.

not needed. you tested your patch, and the update should not change the result.

> 
> - The sentence saying the change and the message were written with an
>   AI coding assistant is no longer in the changelog. I'm fine either
>   way, I only mention it in case that was not intended.

It was intended. Current consensus appears to be that discussion of coding
agents belongs in the cover letter or "below the cut", not in the git history.

> 
> Thanks to Baochen and Rameshkumar for the reviews.
> 
> Christopher


