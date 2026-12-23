# Contributing

Thanks for your interest in the case. You don't need to write code to help: telling us how it fits your VNA is the most useful contribution of all.

By taking part you agree to follow the [code of conduct](CODE_OF_CONDUCT.md).

## Ways to help

- **Say how it fits.** Open a [fit report](../../issues/new?template=fit_report.md), whether it fits or not.
- **Report a problem** in a [bug report](../../issues/new?template=bug_report.md).
- **Suggest an improvement** in a [feature request](../../issues/new?template=feature_request.md).
- **Send a fix** as a pull request. For anything larger than a small fix, please open an issue first.

## Changing the model

1. Fork the repository and create a branch.
2. Edit `nanovna_fv2_case.scad`. Use the parameters at the top where you can, rather than new numbers further down.
3. Run the eight collision checks. The README explains [how to read the results](README.md#check-your-changes).

   ```bash
   for n in 1 2 3 4 5 6 7 8; do
     echo "== check $n"
     openscad -D 'PART="check"' -D CHECK=$n -o check.stl nanovna_fv2_case.scad
   done
   rm -f check.stl
   ```

4. Run `print/build.sh` and slice the result. Parts must print **without supports**.
5. Commit the updated files in `print/` together with the model. If the look changed, run `docs/render.sh` too.

`docs/render.scad` repeats the case thickness and the height of the display. Update them if you change those dimensions.

## Pull requests

- Keep each pull request to one subject.
- Say what you printed or tested, and what you didn't.
- Add a line under "Unreleased" in the [changelog](CHANGELOG.md).

## Licence

Contributions are published under the same terms as the project: [CC BY-SA 4.0](LICENSE) for the design and documentation, [MIT](LICENSE-CODE.md) for the scripts.
