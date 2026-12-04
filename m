Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408088;
	b=UMXi1tb82Y4BQ/gFz6zawXGgso0Zt3V1KoOXw8ySconIsfltLRXecupi2LXnLoQqhn+j
	 EKTNUDgU89wd56cHM/WqSLcSDQJPbyGZjrLbZIsUJd84rG4jBWZtiQAQJxlS3ErVJT6C8
	 CfiB5zU79yCcAB3eQiK8/UZrakEBPuu7gHsr5FHJPFmdN097cHxdw+EtSZlwUbo+tart+
	 69mrob9NsvHE7nutwpRFrP3oVqvVzRA4TVaRBaBaHCquiztCYYlqRBp0QLRkl07x2OE1O
	 ae6/1DbpYVnvnfUA0dKvNL3dEuBvIVfBhuA0TwdMBwkrU1mey3hmXGv+VrKfZmvnqyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408088;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U2Cgv9Y/OK5Kx0Yn8KGZgTgMq29CCv6oUf9KpUopeZU=;
	b=iL32a2sJirSAPT93pdwpZA0JgXUk6LUcVM5qQLXWc7cot6YQbFhuiqUI+2gATMVz3QoK
	 nhhnplnv1s0wp2AYB/Gr/R9MGVOZbHDLKo2+gNYC44yTcMYadVkoPinFpIyQerP+Uzkb9
	 aZeGmZnaG0Z+Or1jAlx/zeVBCeNXaowlXIciAOOItOBd7kexHsz/tNPxFVdRLOrLxkUiq
	 tx93E9MzJwwMrU5enI2zm04FDcIKe14CwTTaSMtGk7qssPI9SZko/f+ftHMWUZuQqmuh1
	 GCvSxPVdp0uAcDyvR4KsjpmyxUcUDF4hOCNejLK1BNQNcJ4AcDoQOyg/FZniIJ370/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYDJY9yt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2335606A681;
	Fri,  4 Dec 2026 18:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYDJY9yt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B5E1F00A1C;
	Fri,  4 Dec 2026 18:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408088;
	bh=U2Cgv9Y/OK5Kx0Yn8KGZgTgMq29CCv6oUf9KpUopeZU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kYDJY9ytSrdza3cxQ2GXgRQr/W7rwjzn4Pq5RNntv7+fF1tONF/6VgsmSME/yzT1f
	 ZOkTATgjMI5lTp3UKMMXHZW9rwBToZayCkKA0wT3lz+xE1HMnbCKshstvXsyyyRVEg
	 cIMsiylA+vBWCR4nfR0SXd6zTZP3FWLXilfipuCq9F5+KMJ9oFGqs4laJcSXGiewmh
	 WTwah/oL//rfoyi55+334YwSznsapW7WDT/f6sCw6bvXzgEWp/aQzYoeDhW2ZOJc/E
	 XvWj8MACUb9RBLzoU3MF/R7wBqK9qdSll/lBxstmgAWv2PRrai029bMMXTC5n++vqE
	 4LjJLbNjA3LkA==
Date: Fri, 4 Dec 2026 18:14:40 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Alexandru Elisei <alexandru.elisei@arm.com>
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	will@kernel.org, mark.rutland@arm.com, linux-perf-users@vger.kernel.org, 
	catalin.marinas@arm.com, james.clark@linaro.org
Subject: Re: [RFC PATCH v7 13/28] KVM: arm64: Add SPE VCPU device attribute
 to set the SPE device
Message-ID: <axL4rayGF54n9Wpf@pazuzu>
References: <20260903160623.315525-1-alexandru.elisei@arm.com>
 <20260903160623.315525-14-alexandru.elisei@arm.com>
 <auHUUHYtQXg0imDt@gremlin>
 <awmdZLXCSa8fBtJw@raptor>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awmdZLXCSa8fBtJw@raptor>

On Fri, Nov 27, 2026 at 03:10:28PM +0000, Alexandru Elisei wrote:
> Hi Lorenzo,
>
> On Wed, Oct 28, 2026 at 01:11:54PM +0000, Lorenzo Stoakes (ARM) wrote:
> > On Thu, Sep 03, 2026 at 05:06:08PM +0100, Alexandru Elisei wrote:
> > > To support systems where there is more than one SPE instance, or where not
> > > all the PEs have SPE, add KVM_ARM_VCPU_SPE_CTRL(KVM_ARM_VCPU_SPE_ID) for
> > > userspace to set the SPE instance it wants the virtual machine to use.
> > > Similar to the PMU, it is entirely up to userspace to make sure the VCPUs
> > > are run only on the physical CPUs which share this SPE instance.
> >
> > OK but this is enforced by KVM right? So while it's up to userspace to
> > ensure affinity, this is checked for and if the user gets it wrong KVM will
> > bail AFAICT?
>
> Yes.
>
> >
> > So I'd probably add something here about what happens if you don't do this
> > - i.e. 'this is checked on vCPU load via kvm_arch_vcpu_load(), and if the
> > CPU does not share the SPE instance specified, KVM will eventually error
> > out to userspace.'
>
> Ok.
>
> >
> > >
> > > If the ioctl is called for multiple VCPUs, userspace must use the same
> > > SPE identifier for each of the VCPUs.
> > >
> > > Signed-off-by: Alexandru Elisei <alexandru.elisei@arm.com>
> > > ---
> > >  Documentation/virt/kvm/devices/vcpu.rst | 32 +++++++++
> > >  arch/arm64/include/asm/kvm_host.h       |  4 ++
> > >  arch/arm64/include/asm/kvm_spe.h        | 19 ++++++
> > >  arch/arm64/include/uapi/asm/kvm.h       |  1 +
> > >  arch/arm64/kvm/arm.c                    | 43 ++++++++++++
> > >  arch/arm64/kvm/pmu-emul.c               | 11 ++-
> > >  arch/arm64/kvm/spe.c                    | 90 +++++++++++++++++++++++++
> > >  7 files changed, 198 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/Documentation/virt/kvm/devices/vcpu.rst b/Documentation/virt/kvm/devices/vcpu.rst
> > > index d30b2f7fec9a..d60dd1daa67f 100644
> > > --- a/Documentation/virt/kvm/devices/vcpu.rst
> > > +++ b/Documentation/virt/kvm/devices/vcpu.rst
> > > @@ -329,3 +329,35 @@ Specifies the Profiling Buffer management interrupt number. The interrupt number
> > >  must be a PPI and the interrupt number must be the same for each VCPU. Arm
> > >  recommends 21 as the interrupt number. SPE virtualization requires an in-kernel
> > >  vGIC implementation.
> > > +
> > > +5.2 ATTRIBUTE: KVM_ARM_VCPU_SPE_ID
> > > +------------------------------------------
> > > +
> > > +:Parameters: in kvm_device_attr.addr the address to an int representing the SPE
> > > +             identifier.
> > > +
> > > +:Returns:
> >
> > Hmm this is a nit obviously but this is inconsistent from the previous doc
> > edit which uses 'Returns:' so I think better to choose one and stick with
> > it :)
>
> I have chosen 'Returns:'.
>
> >
> > > +
> > > +	 =======  =========================================================
> > > +	 -EBUSY   Virtual machine has already run
> > > +	 -EFAULT  Error accessing the SPE identifier
> > > +	 -EINVAL  A different SPE instance already assigned, or no physical
> > > +                  CPUs found
> >
> > With the introduction of kvm_update_supported_cpus() and PMU also using
> > that, I think you need to add an -EINVAL line to the PMU doc entry too.
>
> Will do.

Thanks for all the above!

>
> >
> > > +	 -ENXIO   SPE not supported or not properly configured, or the SPE
> > > +                  module not loaded
> > > +	 -ENODEV  KVM_ARM_VCPU_HAS_SPE VCPU feature not set
> >
> > Should be KVM_ARM_VCPU_SPE? Looking back I think you also typo'd this in
> > the previous commit? Very easily done obviously :P
>
> Yeah, I kept going back and forth on the names.

Thanks, yeah it's very understandable! :)

>
> >
> > > +	 =======  =========================================================
> > > +
> > > +Required.
> > > +
> > > +Request that the VCPU uses the specified SPE instance. The SPE identifier can be
> > > +read from the 'type' file for the desired SPE instance under /sys/devices (or,
> > > +equivalent, /sys/bus/event_source). Must be set for at least one VCPU, in which
> > > +case all the other VCPUs will use the same SPE instance. Once a SPE instance has
> > > +been set, attempting to set a different one will result in an error.
> > > +
> >
> > I think you need a paragraph here to explain that you must ensure that
> > physical CPUs assigned to vCPUs must share the same SPE instance, and
> > failing to do so will result in KVM returning an error when the vCPU is
> > attempted to be run.
>
> Ok.
>
> >
> > > +Similar to KVM_ARM_VCPU_PMU_V3_CTRL(KVM_ARM_VCPU_PMU_SET_PMU), userspace is
> > > +responsible for making sure that the VCPU is run only on physical CPUs which
> > > +share the specified SPE instance. If the VCPU has a PMU assigned, and there are
> >
> > I think the 'userspace is responsible for making sure that the VCPU is run
> > only on physical CPUs which share the specified SPE instance' bit can be
> > hoisted into the suggested paragraph above, leaving this one to focus on
> > SPE/PMU interactions.
> >
> > And I think the SPE-specific bit shouldn't mention a similarity to PMU, I
> > think that's confusing in itself.
>
> Ok.
>
> >
> > > +no physical CPUs which share the same SPE and PMU instance, an error is
> > > +returned.
> >
> > This is overall unclear I think. It starts with 'similar to PMU' then
> > mentions an actual interaction between PMU/SPE. So, as above, I suggest
> > separating these two out.
> >
> > And here I think you should be a lot clearer about that PMU/SPE
> > interaction, something like:
> >
> > "Both SPE and PMU restrict supported physical CPUs to the subset which
> > share the selected SPE or PMU instance.
> >
> > If both are selected, the subsets must overlap, otherwise there would be no
> > physical CPU on which the vCPUs could run.
> >
> > If this happens, whichever of KVM_ARM_VCPU_SPE_ID or
> > KVM_ARM_VCPU_PMU_V3_SET_PMU specified it returns -EINVAL.
> >
> > Note that the default PMU selected by KVM is not taken into account by this
> > check, it only applies when a specific PMU instance has been selected via
> > KVM_ARM_VCPU_PMU_V3_SET_PMU."
>
> Ok.

Thanks for this + the above!

>
> >
> > > diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> > > index e7332bd82bf3..10fa223bdbda 100644
> > > --- a/arch/arm64/include/asm/kvm_host.h
> > > +++ b/arch/arm64/include/asm/kvm_host.h
> > > @@ -382,6 +382,7 @@ struct kvm_arch {
> > >  	 */
> > >  	unsigned long *pmu_filter;
> > >  	struct arm_pmu *arm_pmu;
> > > +	struct kvm_spe kvm_spe;
> >
> > I think we can do away with the kvm_ prefix on the value name?
>
> I don't see a reason to change it.

It's a nit really, kvm->arch.kvm_spe.spe_dev seems like a mouthful.

>
> This is an **RFC**, and I would rather we focus on the general approach and on
> correctness, and leave variable name changes that propagate to almost all
> remaining patches for when the series stabilizes.

The intent of me reviewing this thoroughly is to get it into non-RFC shape as
per the cover letter thread :)

I am hoping to save you work in reiterations by dedicating a lot of time to at
least one really pedantic run-through.

But as above, that's a nit and not the most important thing in the world :)


>
> >
> > > +};
> >
> > This looks a little silly as a one field struct, but presumably because you
> > add more later. I think worth saying so in the commit message?
>
> I don't think it's worth it.

OK!

>
> >
> > > +
> > >  struct kvm_vcpu_spe {
> > >  	int irq_num;		/* Buffer management interrupt number */
> > >  };
> > > @@ -20,10 +25,17 @@ bool kvm_supports_spe(void);
> > >  #define vcpu_has_spe(vcpu)					\
> > >  	(vcpu_has_feature(vcpu, KVM_ARM_VCPU_SPE))
> > >
> > > +void kvm_spe_destroy_vm(struct kvm *kvm);
> >
> > This naming feels weird, reads to me like 'spe, destroy the vm' which is
> > probably not the intent :P
>
> I see your point.
>
> >
> > Maybe just kvm_spe_destroy()?
>
> I have changed it to kvm_destroy_vm_spe(kvm).

Thanks!

> > > diff --git a/arch/arm64/include/uapi/asm/kvm.h b/arch/arm64/include/uapi/asm/kvm.h
> > > index b9e5019181eb..8ffa3e89d38c 100644
> > > --- a/arch/arm64/include/uapi/asm/kvm.h
> > > +++ b/arch/arm64/include/uapi/asm/kvm.h
> > > @@ -448,6 +448,7 @@ enum {
> > >  #define   KVM_ARM_VCPU_PVTIME_IPA	0
> > >  #define KVM_ARM_VCPU_SPE_CTRL		3
> > >  #define   KVM_ARM_VCPU_SPE_IRQ		0
> > > +#define   KVM_ARM_VCPU_SPE_ID		1
> > >
> > >  /* KVM_IRQ_LINE irq field index values */
> > >  #define KVM_ARM_IRQ_VCPU2_SHIFT		28
> > > diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> > > index 763b102dc51f..132df44c3088 100644
> > > --- a/arch/arm64/kvm/arm.c
> > > +++ b/arch/arm64/kvm/arm.c
> > > @@ -336,6 +336,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
> > >  	kfree(kvm->arch.sysreg_masks);
> > >  	kvm_destroy_vcpus(kvm);
> > >
> > > +	kvm_spe_destroy_vm(kvm);
> > > +
> > >  	kvm_unshare_hyp(kvm, kvm + 1);
> > >
> > >  	kvm_arm_teardown_hypercalls(kvm);
> > > @@ -612,6 +614,47 @@ void kvm_arch_vcpu_unblocking(struct kvm_vcpu *vcpu)
> > >
> > >  }
> > >
> > > +int kvm_update_supported_cpus(struct kvm *kvm, cpumask_t *pmu_cpus,
> > > +			      cpumask_t *spe_cpus)
> >
> > This interface is really awkward - it's unclear whether you need to pass
> > one + other NULL, or both, and what happens in each situation.
>
> Yeah, it's not great, I'll try to make it better.

Thanks!

>
> >
> > And it turns out that actually you should only specify one of them with the
> > other NULL as it stands.
> >
> > It seems to me SPE vs. PMU is just immaterial here, and you should simply
> > have:
> >
> > int kvm_restrict_supported_cpus(struct kvm *kvm, const cpumask_t *mask)
> > {
> > 	lockdep_assert_held(&kvm->arch.config_lock);
> >
> > 	if (!cpumask_intersects(kvm->arch.supported_cpus, mask))
> > 		return -EINVAL;
> >
> > 	cpumask_and(kvm->arch.supported_cpus, kvm->arch.supported_cpus, mask);
> > 	return 0;
> > }
> >
> > Then all the complexity goes away.
> >
> > I think it's then simplest to simply disallow re-selection for both SPE and
> > PMU, returning -EBUSY if they're already selected.
> >
> > That way it's very clear-cut - you set these once and only once.
>
> I don't think it's a good idea to introduce a potentially userspace breaking
> change because you don't like the code.

Ack on the uAPI bit, perhaps not worth fiddling about with something that
might be relied upon.

>
> If you feel strongly about it, you can send a patch right now to forbid
> userspace from changing the PMU.

:)))

But I think we can still do better than an allocation/goto/etc. etc.

So adapting the above something like:

int kvm_set_supported_cpus(struct kvm *kvm, const struct cpumask *cpus,
                           const struct cpumask *other)
{
	lockdep_assert_held(&kvm->arch.config_lock);

	if (!other) {
		cpumask_copy(kvm->arch.supported_cpus, cpus);
		return 0;
	}

	if (!cpumask_intersects(cpus, other))
		return -EINVAL;

	cpumask_and(kvm->arch.supported_cpus, cpus, other);
	return 0;
}

...

/* PMU: recompute, so selecting a new PMU keeps working */
ret = kvm_set_supported_cpus(kvm, &arm_pmu->supported_cpus,
		kvm_spe_cpus(kvm));	/* NULL if no SPE device */

...

/* SPE: set once so subset whatever is there */
ret = kvm_set_supported_cpus(kvm, &spe_pmu->supported_cpus,
		kvm->arch.supported_cpus);

Which I think should cover everything off?

And also it means there's no longer an -ENOMEM to worry about or document
here which is nice :) and I think the sashiko cpumask_var_t issue is
resolved by it too.

>
> [..]
> >
> > > +
> > >  static int kvm_arm_pmu_v3_set_pmu(struct kvm_vcpu *vcpu, int pmu_id)
> > >  {
> > >  	struct kvm *kvm = vcpu->kvm;
> > > @@ -1104,8 +1109,11 @@ static int kvm_arm_pmu_v3_set_pmu(struct kvm_vcpu *vcpu, int pmu_id)
> > >  				break;
> > >  			}
> > >
> > > +			ret = kvm_pmu_update_supported_cpus(kvm, &arm_pmu->supported_cpus);
> > > +			if (ret)
> > > +				break;
> > >  			kvm_arm_set_pmu(kvm, arm_pmu);
> > > -			cpumask_copy(kvm->arch.supported_cpus, &arm_pmu->supported_cpus);
> > > +
> >
> > Looks like a stray extra line here?
>
> Fixed.
>
> >
> > >
> > >  			/*
> > >  			 * Since a specific PMU is explicitly selected,
> > > @@ -1117,7 +1125,6 @@ static int kvm_arm_pmu_v3_set_pmu(struct kvm_vcpu *vcpu, int pmu_id)
> > >  				kvm->arch.pmmir_slots =
> > >  					FIELD_GET(ARMV8_PMU_SLOTS,
> > >  						  arm_pmu->reg_pmmir);
> > > -			ret = 0;
> >
> > I guess because you assign ret above (and if non-zero bail) you don't need
> > to reset here, but probably worth keeping just to be really clear as to
> > intent?
>
> Ok.

Thanks for above bits! :)

> > > +{
> > > +	struct arm_spe_pmu *spe_pmu;
> > > +
> > > +	guard(mutex)(&spe_pmus_lock);
> > > +
> > > +	spe_pmu = kvm->arch.kvm_spe.spe_pmu;
> > > +	if (!spe_pmu)
> > > +		return;
> > > +
> > > +	module_put(spe_pmu->pmu.module);
> >
> > Does spe_pmus_lock (hopefully spe_instances_lock in future :P) need to be
> > held over module_put()? Seems unnecessary.
>
> Looks alright to me.

What is the lock protecting over module_put()? I thought only the spe_pmus list
which isn't touched there is it?

>
> >
> > > +}
> > > +
> > > +bool kvm_spe_pmu_set(struct kvm *kvm)
> >
> > See comments above re: naming.
> >
> > > +{
> > > +	return !!kvm->arch.kvm_spe.spe_pmu;
> >
> > This !! is unnecessary. The conversion to bool handles it for you.
>
> Ok.

Thanks!

> > > +	struct spe_pmu_entry *entry;
> > > +
> > > +	if (kvm_vm_has_ran_once(kvm))
> > > +		return -EBUSY;
> > > +
> > > +	guard(mutex)(&spe_pmus_lock);
> > > +
> > > +	list_for_each_entry(entry, &spe_pmus, link) {
> > > +		if (entry->spe_pmu->pmu.type == spe_id) {
> > > +			spe_pmu = entry->spe_pmu;
> > > +			break;
> > > +		}
> > > +	}
> > > +
> > > +	if (!spe_pmu)
> > > +		return -ENXIO;
> > > +
> > > +	existing_spe_pmu = kvm_spe->spe_pmu;
> > > +	if (existing_spe_pmu) {
> > > +		if (existing_spe_pmu != spe_pmu)
> > > +			return -EINVAL;
> >
> > This really should be -EBUSY for consistency I think.
>
> Consistency with what?

With how 'already configured, can't change it' errors are reported
elsewhere. SET_PMU returns -EBUSY when a filter has been set for a
different PMU, and this attribute itself returns -EBUSY once the VM has
run, so this is inconsistent.

It also matters for userspace to differentiate between failure states -
EINVAL means both 'a different SPE device is already assigned' and 'no
physical CPUs in common', returning -EBUSY for the first one solves that.

> >
> > Assuming you are on board with the suggested rework, I feel like this patch
> > needs splitting up into:
>
> I'm not going to risk breaking userspace, and without that I don't see the need
> to create a separate patch to introduce a one line helper.

The suggested helper is >1 line and eliminates a bunch of code including
allocation and a goto.

With the suggested code above adapted to your uAPI comment it reduces ~48
lines down to 16 and also eliminates an unnecessary allocation, and tricky
failure paths as a result.

Sorry if I didn't make it clear that this was the point of that!

--
Cheers, Lorenzo
