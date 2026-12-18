Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612177;
	b=y7rKogLtNQQuSQBdruzcTsjGoMHxPXfzhlLJbYPhqRsUicIjrhs6CQ9IWKFedjqe/42i
	 exYNhyhSZ9rNqd2up8swt+run7Ck55GVHS7813q26UAOt8FrNG2KOutDQNH+G0YaeIl4D
	 r9IZNEqe83rprBb8OF9bSYXtKKXC72k7XVuLjl+FjkiZAG1/4F3v+wN65zDxYYSzuAsZk
	 chylMqp1XDkU+q/iIOErVpy1KXBqzrqwd9Z+WC51o0ROTuEDNeZwPHZeXh5Ine/40Msto
	 VZ+0FUTPD3mwpu20sIPNlJ6n9JJs9ucp/yCwCsj3sg5aJkGe2k8qnhFPF0n+x+NljtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
	b=jPdD3Skc/lF12MlPCThLdAn/jAADELbZiqv4Bqewy5mZyslaH2cRprMGTGzSzlYpV5lx
	 cDhRdoKREq1/4SueMwaJ5MXZfhpxDKudKic9W0udut5RDy8PmfZ2N/iZRbmL3kaopKQaZ
	 pgxW1ZfWgeE3XwEWYwKGseflbkhv18mpO7AZpl6nyQbip/YYE1aGTXkPMu/uyfg30oFjx
	 hCetSUp+NamDZQ4jNA4BBug2meNZ0zLHkZvqmppDZ4727tPDdYz6WX8Re7Cr5aZJkwBZ9
	 QICltWOYc28vgEHiNVUWgXaf4/2tLY95q7Qrcb9ZaBEL6TGB+LM6aMNImE8+8P066Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KexKn5Zn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D373606A334
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 16:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D373606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KexKn5Zn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
	b=KexKn5Znd48bdchDaOG60wtacwEPXADXfG3+0SY+AqC2pHK5T8hhheb3fNQ4k8mltFAEzd
	7glDadzkZPtwvh/81XwrhkXgFpWzJQbmnJXb2leex+1yzFL+JpN/9MprWfFxlxvR5z8XMY
	QZjf7uCgnMBj4Txk8UVeXF2i1ujTJ3Y=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-365-Q6PSFVxcMNq1rFpSpJjyzg-1; Fri, 18 Dec 2026 16:42:53 +0000
X-MC-Unique: Q6PSFVxcMNq1rFpSpJjyzg-1
X-Mimecast-MFC-AGG-ID: Q6PSFVxcMNq1rFpSpJjyzg_1797612172
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso2672910a91.0
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 08:42:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612172; x=1798216972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
        b=YdrJQSfiBI62MAu+ze0t4bKNF8Y/OFWNmNnZHsw1OeB0D47JU5wSXlrCcEgKsIGpbs
         GCY5mS/pzIVXTflX23XD6EavMXu3BSEHfbj+ukJr9A2QpXIoxAvPDrsVbSeOxXOsSBrZ
         RLDaZ6Dazv1NaFZl4OmhLICbg/QcHva0mV4zFRKzBQrymqIWL+ddwawX0lx8xGhfmojz
         c/LLv4iwopFl+acyuENOtWnNdoZDV3ckM/t85A3P4FiNJv1fZtrsedSWf77cc8cts2Qv
         ftvX5r5ElBdVhlDPSgf9ttJ/8ORwViWDytsirudVcpPFpjYoxxwnCQySaeuSQu1QdZMH
         pnRw==
X-Forwarded-Encrypted: i=1; AL+hErH9u0OPSkmC3sfXH3MMtkDS7j4XDiUvstPaiKyjRc9+U6a+9jHr5XaJnI0WRQhTnmCicv0eQgM=@lists.linux.dev
X-Gm-Message-State: AB4q+uElqdVtSRWc/HkeLY4uTGsVh3KxPSa5NJsfS33dYRmPHM2Kdrfq
	t6pyFcBcVA9Nmr6n6C0Nuswg0cTeCvHwfAROuGiwj3sgmdE+dZmsittLSDN+FDvxbTOi6XWoOsi
	BqfmvYLidPB8kCwqG1T3ILfiiwE6ZS4e3ZsxzQTW7ybuZCnimVc2fHJ1pO0wvB3MKRWtMrZ4psN
	8zpbBbrZC/4OMERnlFoozljz75TKd5xqRLipTPG7ZHjl4=
X-Gm-Gg: AZFdTZe3o/MLFxE+QAhaKovzXKQddU62Xp4DJagMnrDe4bwCU6j/VglTV0GDvOfaYxW
	bAPdsOBT6jvDMqPH/zjB4nCJzi0VsuTr+RnY6k/XUT7bjcHas4uOHs6AgVexlkjUQVdOjPTzYhr
	4LWq/+gh9nYxUj/U11YAiM6T/1mKNCjb08oZiz0pAfHOSb098Y5iu0EmUTpEjBTr301WiPt2jid
	/36zp1Evtdw/AmeMKBMCnNy6euFYJVXka44DX9X3SNoTEYDJQlFqu2z/2dgqLD3f6RQMyHZxPTJ
	6tUs3znpTCQuC2CS9bd8DQc22EkMF4A=
X-Received: by 2002:a17:90b:55ce:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b96f55ada2mr5300207a91.9.1797612171815;
        Fri, 18 Dec 2026 08:42:51 -0800 (PST)
X-Received: by 2002:a17:90b:55ce:b0:3ac:9669:846b with SMTP id
 98e67ed59e1d1-3b96f55ada2mr5300187a91.9.1797612171344; Fri, 18 Dec 2026
 08:42:51 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ayLeVEx03Kp3adBG@kernel.org>
In-Reply-To: <ayLeVEx03Kp3adBG@kernel.org>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:42:38 +0100
X-Gm-Features: Aa3M54omvLqbct12Iv6ysQzQF_kXT0QgPb5FPpidlvLtCwovhmiW_5s49jk8R3k
Message-ID: <CABgObfa-9nxdcbA+JqnY3e2dmv3_f_DPAc57eeqU9YPhqGRknA@mail.gmail.com>
Subject: Re: [GIT PULL] KVM/arm64 updates for 7.5
To: Oliver Upton <oupton@kernel.org>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Marc Zyngier <maz@kernel.org>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Bmqz7S9dkMXcxctI19ZyEgyv7CaAF7qspVZb4fuXr_c_1797612172
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:54=E2=80=AFPM Oliver Upton <oupton@kernel.org> wr=
ote:
>
> Hi Paolo,
>
> Here's the bulk of the KVM/arm64 changes for 7.5. Well, if you could call
> it that. The deluge of fixes continues which mixed poorly with bandwidth
> limitations, leading to this release being quite thin.
>
> The biggest update we have here is the sysreg infrastructure is now share=
d
> with S390. Included here is the arm64 patch prefix which is on a topic
> branch appearing in both ours and the KVM/s390 pull [1]. Besides that, we=
've
> picked a bunch of new architectural features for protected VMs and variou=
s
> minor fixes and improvements throughout the shop.
>
> I do not see the fix volume decreasing, so please anticipate several pull
> requests coming your way this release cycle. Also, I notice you haven't
> pulled Marc's final batch of fixes yet [2]. Ideally that goes into 7.4,
> if you want me to pull the fixes and re-tag then please let me know.

Pulled, thanks. There was a conflict, which was easy to solve, with
commit fb92b5981ae3 ("KVM: arm64: Fix THP block mapping when the PMD
level is folded", 2026-11-23).

Paolo
